enum OrderStatus {
  draft,
  pending,
  preparing,
  ready,
  served,
  completed,
  cancelled,
}

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
        OrderStatus.draft => 'مسودة',
        OrderStatus.pending => 'قيد الانتظار',
        OrderStatus.preparing => 'قيد التحضير',
        OrderStatus.ready => 'جاهز',
        OrderStatus.served => 'تم التقديم',
        OrderStatus.completed => 'مكتمل',
        OrderStatus.cancelled => 'ملغي',
      };
}
