import 'package:isar_community/isar.dart';

import '../../features/categories/data/models/category_isar_model.dart';

import '../../features/orders/data/models/order_isar_model.dart';
import '../../features/orders/data/models/order_item_isar_model.dart';


import '../../features/products/data/models/product_isar_model.dart';
import '../../features/settings/data/models/settings_isar_model.dart';

import 'isar_database.dart';

class DatabaseInitializer {
  const DatabaseInitializer._();

  static Future<Isar> initialize() async {
    return IsarDatabase.open(
      schemas: const [
        CategoryIsarModelSchema,
        ProductIsarModelSchema,
        OrderIsarModelSchema,
        OrderItemIsarModelSchema,
        SettingsIsarModelSchema,
      ],
    );
  }
}