import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/product.dart';

part 'product_event.freezed.dart';

@freezed
sealed class ProductEvent with _$ProductEvent {
  const factory ProductEvent.loadRequested() = ProductLoadRequested;
  const factory ProductEvent.searchChanged(String query) = ProductSearchChanged;
  const factory ProductEvent.categoryChanged(int? categoryId) =
      ProductCategoryChanged;

  const factory ProductEvent.createRequested({
    required String name,
    required int categoryId,
    required int priceMilli,
    String? imagePath,
    String? barcode,
    String? description,
    @Default(0) int sortOrder,
  }) = ProductCreateRequested;

  const factory ProductEvent.updateRequested(Product product) =
      ProductUpdateRequested;

  const factory ProductEvent.statusChanged(
    int id,
    bool value,
  ) = ProductStatusChanged;

  const factory ProductEvent.availabilityChanged(
    int id,
    bool value,
  ) = ProductAvailabilityChanged;

  const factory ProductEvent.deleteRequested(int id) =
      ProductDeleteRequested;
}
