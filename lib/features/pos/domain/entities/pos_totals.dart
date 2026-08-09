import 'package:freezed_annotation/freezed_annotation.dart';

part 'pos_totals.freezed.dart';

@freezed
abstract class PosTotals with _$PosTotals {
  const factory PosTotals({
    @Default(0) int subtotalMilli,
    @Default(0) int discountMilli,
    @Default(0) int taxMilli,
    @Default(0) int totalMilli,
    @Default(0) int receivedMilli,
    @Default(0) int changeMilli,
  }) = _PosTotals;
}
