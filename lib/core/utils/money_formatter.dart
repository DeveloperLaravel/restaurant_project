import '../constants/app_constants.dart';

class MoneyFormatter {
  const MoneyFormatter._();

  static String format(
    int milli, {
    String symbol = AppConstants.currencySymbol,
  }) {
    return '${(milli / AppConstants.moneyScale).toStringAsFixed(3)} $symbol';
  }

  static int parseToMilli(String value) {
    final parsed = double.tryParse(
          value.trim().replaceAll(',', '.'),
        ) ??
        0;

    return (parsed * AppConstants.moneyScale).round();
  }
}
