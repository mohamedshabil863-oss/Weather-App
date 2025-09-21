import 'package:weather_app/imports_bindings.dart';

@immutable

///
abstract class Dialogs {
  ///Show snackbar withoud context
  static Future<void> showSnack([String? msg]) async {
    ScaffoldMessenger.of(Feggy.navKey.currentContext!).showSnackBar(
      SnackBar(
        content: Text(msg ?? 'Something went wrong! Please try again later.'),
      ),
    );
  }
}
