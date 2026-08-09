import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../orders/domain/entities/payment_method.dart';
import '../../domain/entities/cart_item.dart';
import '../../domain/entities/pos_totals.dart';
import '../../domain/usecases/calculate_totals.dart';
import '../../domain/usecases/complete_sale.dart';
import '../../domain/usecases/print_order.dart';
import 'pos_event.dart';
import 'pos_state.dart';

@injectable
class PosBloc extends Bloc<PosEvent, PosState> {
  PosBloc({
    required CompleteSale completeSale,
    required PrintOrder printOrder,
    required CalculateTotals calculateTotals,
  // ignore: prefer_initializing_formals
  })  : _completeSale = completeSale,
        // ignore: prefer_initializing_formals
        _printOrder = printOrder,
        // ignore: prefer_initializing_formals
        _calculateTotals = calculateTotals,
        super(const PosState()) {
    on<PosEvent>(_onEvent);
  }

  final CompleteSale _completeSale;
  final PrintOrder _printOrder;
  final CalculateTotals _calculateTotals;

  Future<void> _onEvent(
    PosEvent event,
    Emitter<PosState> emit,
  ) async {
    await event.when(
      started: () async {
        emit(const PosState());
      },

      productAdded: (
        productId,
        productName,
        unitPriceMilli,
      ) async {
        final items = [...state.cart];

        final index = items.indexWhere(
          (item) => item.productId == productId,
        );

        if (index == -1) {
          items.add(
            CartItem(
              productId: productId,
              productName: productName,
              unitPriceMilli: unitPriceMilli,
            ),
          );
        } else {
          items[index] = items[index].copyWith(
            quantity: items[index].quantity + 1,
          );
        }

        _emitCart(emit, items);
      },

      quantityIncreased: (productId) async {
        final items = [...state.cart];

        final index = items.indexWhere(
          (item) => item.productId == productId,
        );

        if (index == -1) return;

        items[index] = items[index].copyWith(
          quantity: items[index].quantity + 1,
        );

        _emitCart(emit, items);
      },

      quantityDecreased: (productId) async {
        final items = [...state.cart];

        final index = items.indexWhere(
          (item) => item.productId == productId,
        );

        if (index == -1) return;

        if (items[index].quantity <= 1) {
          items.removeAt(index);
        } else {
          items[index] = items[index].copyWith(
            quantity: items[index].quantity - 1,
          );
        }

        _emitCart(emit, items);
      },

      itemRemoved: (productId) async {
        final items = state.cart
            .where((item) => item.productId != productId)
            .toList();

        _emitCart(emit, items);
      },

      itemNoteChanged: (productId, notes) async {
        final items = [...state.cart];

        final index = items.indexWhere(
          (item) => item.productId == productId,
        );

        if (index == -1) return;

        items[index] = items[index].copyWith(
          notes: _clean(notes),
        );

        _emitCart(emit, items);
      },

      discountChanged: (value) async {
        emit(
          state.copyWith(
            totals: _calculate(
              discountMilli: value < 0 ? 0 : value,
            ),
          ),
        );
      },

      taxChanged: (value) async {
        emit(
          state.copyWith(
            totals: _calculate(
              taxMilli: value < 0 ? 0 : value,
            ),
          ),
        );
      },

      orderTypeChanged: (value) async {
        emit(
          state.copyWith(
            orderType: value,
          ),
        );
      },

      paymentMethodChanged: (value) async {
        final received =
            value == PaymentMethod.cash
                ? state.totals.receivedMilli
                : state.totals.totalMilli;

        emit(
          state.copyWith(
            paymentMethod: value,
            totals: _calculate(
              receivedMilli: received,
            ),
          ),
        );
      },

      receivedChanged: (value) async {
        emit(
          state.copyWith(
            totals: _calculate(
              receivedMilli: value < 0 ? 0 : value,
            ),
          ),
        );
      },

      customerChanged: (name, phone) async {
        emit(
          state.copyWith(
            customerName: _clean(name),
            customerPhone: _clean(phone),
          ),
        );
      },

      orderNoteChanged: (notes) async {
        emit(
          state.copyWith(
            notes: _clean(notes),
          ),
        );
      },

      tableChanged: (tableId) async {
        emit(
          state.copyWith(
            tableId: tableId,
          ),
        );
      },

      clearRequested: () async {
        emit(const PosState());
      },

      checkoutRequested: (printAfterSave) async {
        await _checkout(
          emit,
          printAfterSave,
        );
      },
    );
  }

  void _emitCart(
    Emitter<PosState> emit,
    List<CartItem> cart,
  ) {
    emit(
      state.copyWith(
        cart: cart,
        totals: _calculate(
          cart: cart,
        ),
        status: PosProcessStatus.idle,
        message: null,
      ),
    );
  }

  PosTotals _calculate({
    List<CartItem>? cart,
    int? discountMilli,
    int? taxMilli,
    int? receivedMilli,
  }) {
    return _calculateTotals(
      cart: cart ?? state.cart,
      discountMilli:
          discountMilli ?? state.totals.discountMilli,
      taxMilli:
          taxMilli ?? state.totals.taxMilli,
      receivedMilli:
          receivedMilli ?? state.totals.receivedMilli,
    );
  }

  Future<void> _checkout(
    Emitter<PosState> emit,
    bool printAfterSave,
  ) async {
    if (state.cart.isEmpty) {
      emit(
        state.copyWith(
          status: PosProcessStatus.failure,
          message: 'السلة فارغة',
        ),
      );
      return;
    }

    if (state.paymentMethod == PaymentMethod.cash &&
        state.totals.receivedMilli <
            state.totals.totalMilli) {
      emit(
        state.copyWith(
          status: PosProcessStatus.failure,
          message: 'المبلغ المستلم أقل من الإجمالي',
        ),
      );
      return;
    }

    try {
      emit(
        state.copyWith(
          status: PosProcessStatus.saving,
          message: null,
        ),
      );

      final order = await _completeSale(
        cart: state.cart,
        orderType: state.orderType,
        paymentMethod: state.paymentMethod,
        discountMilli: state.totals.discountMilli,
        taxMilli: state.totals.taxMilli,
        receivedMilli: state.totals.receivedMilli,
        tableId: state.tableId,
        customerName: state.customerName,
        customerPhone: state.customerPhone,
        notes: state.notes,
      );

      if (printAfterSave) {
        emit(
          state.copyWith(
            status: PosProcessStatus.printing,
            lastOrder: order,
          ),
        );

        await _printOrder(
          order: order,
          items: order.items,
        );
      }

      emit(
        PosState(
          status: PosProcessStatus.success,
          message: 'تم حفظ الفاتورة بنجاح',
          lastOrder: order,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: PosProcessStatus.failure,
          message: _message(e),
        ),
      );
    }
  }

  String? _clean(String? value) {
    final result = value?.trim();
    return result == null || result.isEmpty ? null : result;
  }

  String _message(Object error) {
    return error.toString().replaceFirst('Exception: ', '');
  }
}
