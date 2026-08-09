import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_data_source.dart';
import '../mappers/product_mapper.dart';
import '../models/product_isar_model.dart';
import '../services/product_image_service.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  ProductRepositoryImpl(
    this._local,
    this._uuid,
    this._imageService,
  );

  final ProductLocalDataSource _local;
  final Uuid _uuid;
  final ProductImageService _imageService;

  @override
  Future<List<Product>> getProducts() async =>
      (await _local.getProducts()).map((e) => e.toEntity()).toList();

  @override
  Future<List<Product>> getActiveProducts() async =>
      (await _local.getActiveProducts()).map((e) => e.toEntity()).toList();

  @override
  Future<List<Product>> getByCategory(int categoryId) async =>
      (await _local.getByCategory(categoryId))
          .map((e) => e.toEntity())
          .toList();

  @override
  Future<List<Product>> search(String query) async =>
      (await _local.search(query)).map((e) => e.toEntity()).toList();

  @override
  Future<Product?> getById(int id) async =>
      (await _local.getById(id))?.toEntity();

  @override
  Future<Product> create({
    required String name,
    required int categoryId,
    required int priceMilli,
    String? imagePath,
    String? barcode,
    String? description,
    int sortOrder = 0,
  }) async {
    final cleanBarcode = _clean(barcode);

    if (cleanBarcode != null) {
      final duplicate = await _local.getByBarcode(cleanBarcode);
      if (duplicate != null) {
        throw Exception('الباركود مستخدم لمنتج آخر');
      }
    }

    String? savedImagePath;
    if (_clean(imagePath) != null) {
      savedImagePath = await _imageService.saveImage(imagePath!);
    }

    final model = ProductIsarModel()
      ..uuid = _uuid.v4()
      ..name = name.trim()
      ..categoryId = categoryId
      ..priceMilli = priceMilli
      ..imagePath = savedImagePath
      ..barcode = cleanBarcode
      ..description = _clean(description)
      ..isActive = true
      ..isAvailable = true
      ..sortOrder = sortOrder
      ..createdAt = DateTime.now();

    model.id = await _local.save(model);
    return model.toEntity();
  }

  @override
  Future<void> update(Product product) async {
    final old = await _local.getById(product.id);
    if (old == null) throw Exception('المنتج غير موجود');

    final cleanBarcode = _clean(product.barcode);

    if (cleanBarcode != null) {
      final duplicate = await _local.getByBarcode(cleanBarcode);
      if (duplicate != null && duplicate.id != product.id) {
        throw Exception('الباركود مستخدم لمنتج آخر');
      }
    }

    String? finalImagePath = old.imagePath;
    final incomingImage = _clean(product.imagePath);

    // إذا المسار تغيّر وكان ملفًا جديدًا اختاره المستخدم.
    if (incomingImage != null && incomingImage != old.imagePath) {
      final newPath = await _imageService.saveImage(incomingImage);
      await _imageService.deleteImage(old.imagePath);
      finalImagePath = newPath;
    }

    // إزالة الصورة
    if (incomingImage == null && old.imagePath != null) {
      await _imageService.deleteImage(old.imagePath);
      finalImagePath = null;
    }

    final updated = product.copyWith(
      imagePath: finalImagePath,
      barcode: cleanBarcode,
      description: _clean(product.description),
      updatedAt: DateTime.now(),
    );

    await _local.save(updated.toIsarModel());
  }

  @override
  Future<void> setStatus(int id, bool value) async {
    final model = await _local.getById(id);
    if (model == null) throw Exception('المنتج غير موجود');

    model
      ..isActive = value
      ..updatedAt = DateTime.now();

    await _local.save(model);
  }

  @override
  Future<void> setAvailability(int id, bool value) async {
    final model = await _local.getById(id);
    if (model == null) throw Exception('المنتج غير موجود');

    model
      ..isAvailable = value
      ..updatedAt = DateTime.now();

    await _local.save(model);
  }

  @override
  Future<void> delete(int id) async {
    final model = await _local.getById(id);
    if (model == null) return;

    await _local.delete(id);
    await _imageService.deleteImage(model.imagePath);
  }

  String? _clean(String? value) {
    final v = value?.trim();
    return v == null || v.isEmpty ? null : v;
  }
}
