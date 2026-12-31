import 'package:intl/intl.dart';

extension DatetimeExtension on DateTime {
  String get formattedTime => DateFormat('hh:mm:a').format(this);
}
