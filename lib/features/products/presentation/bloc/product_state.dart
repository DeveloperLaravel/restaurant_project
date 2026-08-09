import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_state.freezed.dart';

@freezed
abstract class ProductState with _$ProductState {
  const factory ProductState({
    @Default(<Product>[]) List<Product> products,
    @Default(<Product>[]) List<Product> visibleProducts,
    @Default('') String query,
    int? categoryId,
    @Default(false) bool isLoading,
    @Default(false) bool isWorking,
    String? successMessage,
    String? errorMessage,
  }) = _ProductState;
}
