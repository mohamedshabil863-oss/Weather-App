// import 'package:weather_app/firebase_options.dart';
// import 'package:dev_preview/dev_preview.dart';
import 'package:weather_app/imports_bindings.dart';

/// bootstraping
Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  //* ⚙️ widget binding
  WidgetsFlutterBinding.ensureInitialized();

  //* 🏃 for integrate initial widget
  runApp(
    await builder(),
  );
}
