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

    await Future.delayed(const Duration(seconds: 3));

    // 1. Check the current permission status
    var permission = await Geolocator.checkPermission();

    // 2. If permission is denied, request it from the user
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    // 3. Handle the final permission status
    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      // Permission granted, proceed to the main app screen.
      // The notification check is secondary and shouldn't block entry.
      unawaited(Feggy.pushAndRemoveUntil(const HomePage()));
    } else if (permission == LocationPermission.deniedForever) {
      // The user has permanently denied permission.
      // You should show a dialog explaining that the feature is unavailable
      // and provide a button to open the app settings.
      // For now, we'll navigate to the explanation page.
      unawaited(Feggy.pushAndRemoveUntil(const AllowLocationPage()));
    } else {
      // Permission was denied by the user during the request.
      unawaited(Feggy.pushAndRemoveUntil(const AllowLocationPage()));
    }
  }
}
