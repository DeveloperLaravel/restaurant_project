import 'package:freezed_annotation/freezed_annotation.dart';

part 'product.freezed.dart';

@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String uuid,
    required String name,
    required int categoryId,
    required int priceMilli,
    String? imagePath,
    String? barcode,
    String? description,
    @Default(true) bool isActive,
    @Default(true) bool isAvailable,
    @Default(0) int sortOrder,
    required DateTime createdAt,
    DateTime? updatedAt,
  }) = _Product;
}
