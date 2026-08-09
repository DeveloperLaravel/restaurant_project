import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/order.dart';

part 'order_state.freezed.dart';

@freezed
sealed class OrderState with _$OrderState {
  const factory OrderState.initial() = Initial;
  const factory OrderState.loading() = Loading;
  const factory OrderState.loaded({
    required List<Order> orders,
    @Default('') String searchQuery,
    @Default(false) bool todayOnly,
  }) = Loaded;
  const factory OrderState.success(String message) = Success;
  const factory OrderState.failure(String message) = Failure;
}
