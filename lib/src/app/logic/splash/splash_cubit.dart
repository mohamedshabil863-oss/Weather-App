// ignore_for_file: inference_failure_on_instance_creation

import 'package:weather_app/imports_bindings.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

///
class SplashCubit extends Cubit<SplashState> {
  ///
  SplashCubit() : super(const SplashState());

  ///*
  Future<void> init() async {
    final packageInfo = await PackageInfo.fromPlatform();
    emit(state.copyWith(packageInfo: packageInfo));
    // Wait for 3 seconds
    await Future.delayed(const Duration(seconds: 3));
    // This code will run after the 3-second delay
    App.navKey.currentContext?.pushAndRemoveUntil(
      const AllowLocationPage(),
    );
  }
}
