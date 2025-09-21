import 'package:intl/intl.dart';

class FindNextDays {
  /// Returns a list of the next 6 days, formatted as 'Sunday, 21 September'.
  List<String> getNextSixDaysFormatted() {
    final formattedDays = <String>[];
    final today = DateTime.now();

    // The only change is here: update the format pattern.
    final formatter = DateFormat('EEEE, d MMMM');

    for (var i = 1; i <= 6; i++) {
      final nextDay = today.add(Duration(days: i));
      final dayName = formatter.format(nextDay);
      formattedDays.add(dayName);
    }

    return formattedDays;
  }
}
