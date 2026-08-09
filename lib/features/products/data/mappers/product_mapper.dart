import '../../domain/entities/product.dart';
import '../models/product_isar_model.dart';

extension ProductIsarMapper on ProductIsarModel {
  Product toEntity() => Product(
        id: id,
        uuid: uuid,
        name: name,
        categoryId: categoryId,
        priceMilli: priceMilli,
        imagePath: imagePath,
        barcode: barcode,
        description: description,
        isActive: isActive,
        isAvailable: isAvailable,
        sortOrder: sortOrder,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}

extension ProductDomainMapper on Product {
  ProductIsarModel toIsarModel() => ProductIsarModel()
    ..id = id
    ..uuid = uuid
    ..name = name
    ..categoryId = categoryId
    ..priceMilli = priceMilli
    ..imagePath = imagePath
    ..barcode = barcode
    ..description = description
    ..isActive = isActive
    ..isAvailable = isAvailable
    ..sortOrder = sortOrder
    ..createdAt = createdAt
    ..updatedAt = updatedAt;
}
