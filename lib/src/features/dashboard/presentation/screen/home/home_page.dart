// ignore_for_file: avoid_dynamic_calls

import 'package:weather_app/core/extensions/extension.dart';
import 'package:weather_app/imports_bindings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: AppBar(
          title: const Text('Weather App'),
          centerTitle: true,
          elevation: 0,
          titleTextStyle: AppStyles.text14Px.w500,
        ),
        body: Column(
          children: [],
        ));
  }
}
