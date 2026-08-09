enum OrderType { dineIn, takeaway, delivery }

extension OrderTypeX on OrderType {
  String get label => switch (this) {
        OrderType.dineIn => 'داخل المطعم',
        OrderType.takeaway => 'سفري',
        OrderType.delivery => 'توصيل',
      };
}
