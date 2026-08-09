enum PaymentMethod { cash, card, mixed }

extension PaymentMethodX on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.cash => 'نقدي',
        PaymentMethod.card => 'بطاقة',
        PaymentMethod.mixed => 'مختلط',
      };
}
