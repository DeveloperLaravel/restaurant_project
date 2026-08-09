import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/usecases/cancel_order.dart';
import '../../domain/usecases/create_order.dart';
import '../../domain/usecases/delete_order.dart';
import '../../domain/usecases/get_orders.dart';
import '../../domain/usecases/get_today_orders.dart';
import '../../domain/usecases/search_orders.dart';
import 'order_event.dart';
import 'order_state.dart';

@injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  OrderBloc(
    this._getOrders,
    this._getTodayOrders,
    this._searchOrders,
    this._createOrder,
    this._cancelOrder,
    this._deleteOrder,
  ) : super(const OrderState.initial()) {
    on<LoadRequested>(_onLoad);
    on<TodayRequested>(_onToday);
    on<SearchChanged>(_onSearch);
    on<CreateRequested>(_onCreate);
    on<CancelRequested>(_onCancel);
    on<DeleteRequested>(_onDelete);
  }

  final GetOrders _getOrders;
  final GetTodayOrders _getTodayOrders;
  final SearchOrders _searchOrders;
  final CreateOrder _createOrder;
  final CancelOrder _cancelOrder;
  final DeleteOrder _deleteOrder;

  Future<void> _onLoad(LoadRequested event, Emitter<OrderState> emit) async {
    emit(const OrderState.loading());
    try {
      final orders = await _getOrders();
      emit(OrderState.loaded(orders: orders));
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  Future<void> _onToday(TodayRequested event, Emitter<OrderState> emit) async {
    emit(const OrderState.loading());
    try {
      final orders = await _getTodayOrders();
      emit(OrderState.loaded(orders: orders, todayOnly: true));
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  Future<void> _onSearch(SearchChanged event, Emitter<OrderState> emit) async {
    try {
      final orders = await _searchOrders(event.query);
      emit(OrderState.loaded(orders: orders, searchQuery: event.query));
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  Future<void> _onCreate(CreateRequested event, Emitter<OrderState> emit) async {
    try {
      await _createOrder(event.order);
      emit(const OrderState.success('تم حفظ الطلب بنجاح'));
      add(const OrderEvent.loadRequested());
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  Future<void> _onCancel(CancelRequested event, Emitter<OrderState> emit) async {
    try {
      await _cancelOrder(event.id);
      emit(const OrderState.success('تم إلغاء الطلب'));
      add(const OrderEvent.loadRequested());
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  Future<void> _onDelete(DeleteRequested event, Emitter<OrderState> emit) async {
    try {
      await _deleteOrder(event.id);
      emit(const OrderState.success('تم حذف الطلب'));
      add(const OrderEvent.loadRequested());
    } catch (e) {
      emit(OrderState.failure(_message(e)));
    }
  }

  String _message(Object error) => error.toString().replaceFirst('Exception: ', '');
}
