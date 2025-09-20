import 'package:intl/intl.dart';

extension StringXExtension on String {
  String get amPm {
    try {
      // Parse the time string "00:00:00" to DateTime
      final timeString = split(':').take(2).join(':'); // Get "00:00" part
      final dateTime = DateFormat('HH:mm').parse(timeString);

      // Convert to 12-hour format with AM/PM
      return DateFormat('hh:mm a').format(dateTime); // Returns "00:00 AM"
    } catch (e) {
      //write(e.toString());
      return this;
    }
  }
}
