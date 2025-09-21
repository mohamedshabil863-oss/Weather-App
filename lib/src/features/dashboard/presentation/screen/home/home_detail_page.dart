import 'package:weather_app/imports_bindings.dart';

class HomeDetailPage extends StatelessWidget {
  const HomeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: Column(
          children: [
            Text(
              'Wednesday, 25 May',
              style: AppStyles.text16Px.w400.light,
            ).pOnly(top: 40.r, bottom: 10.r).center,

            /// Weather icon
            Image.asset(
              'assets/images/png/rain (1).png',
              height: 350,
              width: 350,
              fit: BoxFit.cover,
            ).center,

            10.verticalSpace,

            /// Info cards row
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.r),
                gradient: const LinearGradient(
                  colors: [
                    AppColors.primaryColor, // Top color
                    AppColors.dark, // Bottom color
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  InfoCard(label: 'Wind', value: '12km/h'),
                  InfoCard(label: 'Temp', value: '33'),
                  InfoCard(label: 'Humidiy', value: '65%'),
                ],
              ).pad(15.r),
            ),
          ],
        ).pxy(x: 16.r),
      ),
    );
  }
}
