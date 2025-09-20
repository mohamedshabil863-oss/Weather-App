

import 'package:weather_app/imports_bindings.dart';

class PhoneFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final digitsOnly = newValue.text.replaceAll(RegExp(r'\D'), '');

    // limit to max 10 digits
    final limitedDigits = digitsOnly.length > 10
        ? digitsOnly.substring(0, 10)
        : digitsOnly;

    final buffer = StringBuffer();
    for (var i = 0; i < limitedDigits.length; i++) {
      buffer.write(limitedDigits[i]);
      if (i == 3 || i == 7) buffer.write(' ');
    }

    final formatted = buffer.toString().trimRight();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
