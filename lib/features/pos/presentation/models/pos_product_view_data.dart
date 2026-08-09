import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_product_view_data.freezed.dart';

@freezed
abstract class PosProductViewData
    with _$PosProductViewData {
  const factory PosProductViewData({
    required int id,
    required String name,
    required int priceMilli,
    int? categoryId,
    String? categoryName,
    @Default(true) bool isAvailable,
  }) = _PosProductViewData;
}
