import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/product.dart';
import '../../domain/usecases/add_product.dart';
import '../../domain/usecases/delete_product.dart';
import '../../domain/usecases/get_products.dart';
import '../../domain/usecases/toggle_product_availability.dart';
import '../../domain/usecases/toggle_product_status.dart';
import '../../domain/usecases/update_product.dart';
import 'product_event.dart';
import 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  ProductBloc({
    required GetProducts getProducts,
    required AddProduct addProduct,
    required UpdateProduct updateProduct,
    required DeleteProduct deleteProduct,
    required ToggleProductStatus toggleStatus,
    required ToggleProductAvailability toggleAvailability,
  })  : _getProducts = getProducts,
        _addProduct = addProduct,
        _updateProduct = updateProduct,
        _deleteProduct = deleteProduct,
        _toggleStatus = toggleStatus,
        _toggleAvailability = toggleAvailability,
        super(const ProductState()) {
    on<ProductEvent>(_onEvent);
  }

  final GetProducts _getProducts;
  final AddProduct _addProduct;
  final UpdateProduct _updateProduct;
  final DeleteProduct _deleteProduct;
  final ToggleProductStatus _toggleStatus;
  final ToggleProductAvailability _toggleAvailability;

  Future<void> _onEvent(ProductEvent event, Emitter<ProductState> emit) async {
    await event.when(
      loadRequested: () => _load(emit),
      searchChanged: (query) async {
        emit(state.copyWith(
          query: query,
          visibleProducts: _filter(state.products, query, state.categoryId),
        ));
      },
      categoryChanged: (categoryId) async {
        emit(state.copyWith(
          categoryId: categoryId,
          visibleProducts: _filter(state.products, state.query, categoryId),
        ));
      },
      createRequested: (
        name,
        categoryId,
        priceMilli,
        imagePath,
        barcode,
        description,
        sortOrder,
      ) async {
        await _work(
          emit,
          () => _addProduct(
            name: name,
            categoryId: categoryId,
            priceMilli: priceMilli,
            imagePath: imagePath,
            barcode: barcode,
            description: description,
            sortOrder: sortOrder,
          ),
          'تمت إضافة المنتج بنجاح',
        );
      },
      updateRequested: (product) async {
        await _work(
          emit,
          () => _updateProduct(product),
          'تم تعديل المنتج',
        );
      },
      statusChanged: (id, value) async {
        await _work(
          emit,
          () => _toggleStatus(id, value),
          'تم تحديث حالة المنتج',
        );
      },
      availabilityChanged: (id, value) async {
        await _work(
          emit,
          () => _toggleAvailability(id, value),
          'تم تحديث توفر المنتج',
        );
      },
      deleteRequested: (id) async {
        await _work(
          emit,
          () => _deleteProduct(id),
          'تم حذف المنتج',
        );
      },
    );
  }

  Future<void> _load(Emitter<ProductState> emit) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      final products = await _getProducts();
      emit(state.copyWith(
        isLoading: false,
        products: products,
        visibleProducts: _filter(products, state.query, state.categoryId),
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: _message(e),
      ));
    }
  }

  Future<void> _work(
    Emitter<ProductState> emit,
    Future<dynamic> Function() action,
    String message,
  ) async {
    emit(state.copyWith(
      isWorking: true,
      errorMessage: null,
      successMessage: null,
    ));

    try {
      await action();
      final products = await _getProducts();

      emit(state.copyWith(
        isWorking: false,
        products: products,
        visibleProducts: _filter(products, state.query, state.categoryId),
        successMessage: message,
      ));
    } catch (e) {
      emit(state.copyWith(
        isWorking: false,
        errorMessage: _message(e),
      ));
    }
  }

  List<Product> _filter(
    List<Product> products,
    String query,
    int? categoryId,
  ) {
    final q = query.trim().toLowerCase();

    return products.where((product) {
      final categoryOk =
          categoryId == null || product.categoryId == categoryId;

      final queryOk = q.isEmpty ||
          product.name.toLowerCase().contains(q) ||
          (product.barcode?.toLowerCase().contains(q) ?? false);

      return categoryOk && queryOk;
    }).toList();
  }

  String _message(Object e) =>
      e.toString().replaceFirst('Exception: ', '');
}
