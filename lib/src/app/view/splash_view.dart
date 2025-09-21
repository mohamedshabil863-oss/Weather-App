import 'package:weather_app/core/extensions/extension.dart';
import 'package:weather_app/imports_bindings.dart';

///
class SplashView extends StatefulWidget {
  ///
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  late final SplashCubit cubit;

  @override
  void initState() {
    cubit = context.read<SplashCubit>();
    cubit.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Text(
        'Weather App',
        style: AppStyles.text24Px.w600.copyWith(
          color: AppColors.orangeE98B00,
        ),
      ).center,
    );
  }
}
