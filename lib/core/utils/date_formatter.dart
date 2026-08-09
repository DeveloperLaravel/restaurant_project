import 'package:intl/intl.dart';

class AppDateFormatter {
  const AppDateFormatter._();

  static final DateFormat _date = DateFormat('yyyy/MM/dd');
  static final DateFormat _time = DateFormat('HH:mm');
  static final DateFormat _dateTime = DateFormat('yyyy/MM/dd - HH:mm');

  static String date(DateTime value) => _date.format(value);

  static String time(DateTime value) => _time.format(value);

  static String dateTime(DateTime value) => _dateTime.format(value);
}
