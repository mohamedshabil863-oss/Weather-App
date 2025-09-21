import 'package:intl/intl.dart';

extension DateTimeXExtension on DateTime {
  String get EEEdMMM => DateFormat('EEEE, d MMMM').format(this); // Wednesday, 25 May
}
