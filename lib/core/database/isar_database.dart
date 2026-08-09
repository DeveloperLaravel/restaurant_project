import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../constants/database_constants.dart';

class IsarDatabase {
  const IsarDatabase._();

  static Future<Isar> open({
    required List<CollectionSchema<dynamic>> schemas,
  }) async {
    final directory =
        await getApplicationDocumentsDirectory();

    final isar = await Isar.open(
      schemas,
      directory: directory.path,
      name: DatabaseConstants.databaseName,
      inspector: true,
    );

    return isar;
  }
}