import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/order.dart';

part 'order_event.freezed.dart';

@freezed
sealed class OrderEvent with _$OrderEvent {
  const factory OrderEvent.loadRequested() = LoadRequested;
  const factory OrderEvent.todayRequested() = TodayRequested;
  const factory OrderEvent.searchChanged(String query) = SearchChanged;
  const factory OrderEvent.createRequested(Order order) = CreateRequested;
  const factory OrderEvent.cancelRequested(int id) = CancelRequested;
  const factory OrderEvent.deleteRequested(int id) = DeleteRequested;
}
