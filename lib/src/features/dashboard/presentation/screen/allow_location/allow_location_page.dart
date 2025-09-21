import 'package:weather_app/imports_bindings.dart';

class AllowLocationPage extends StatelessWidget {
  const AllowLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Check the Weather',
                    style: AppStyles.text32Px.w700.light,
                  ),
                  TextSpan(
                    text: ' Around You',
                    style: AppStyles.text24Px.w300.light,
                  ),
                ],
              ),
            ).pOnly(top: 40.r, bottom: 20.r),
            Image.asset('assets/images/png/thunderstorm.png'),
            Text(
              'Allow your location to use this app. Location access is mandatory to show weather updates in your area.',
              textAlign: TextAlign.center,
              style: AppStyles.text14Px.w400.light,
            ).pOnly(bottom: 40.r),
            Button.filled(
              title: 'Allow Location Access',
              ontap: () {},
            ).pOnly(bottom: 60.r),
          ],
        ).pxy(x: 16.r),
      ),
    );
  }
}
