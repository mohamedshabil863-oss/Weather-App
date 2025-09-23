import 'package:weather_app/imports_bindings.dart';

class HomeDetailPage extends StatelessWidget {
  const HomeDetailPage(
      {required this.dailyWeatherSummary, required this.day, super.key,});

  final DailyWeatherSummary? dailyWeatherSummary;
  final String? day;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Column(
        children: [
          Text(
            day ?? '',
            style: AppStyles.text16Px.w400.light,
          ).pOnly(top: 80.r, bottom: 10.r).center,

          /// Weather icon
          Image.asset(
            getImageForWeatherType(dailyWeatherSummary?.weatherType),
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
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InfoCard(
                  label: 'Wind',
                  value:
                      '${dailyWeatherSummary?.windSpeed.toString().substring(0, 3)}km/h',
                ),
                InfoCard(
                  label: 'Temp',
                  value:
                      '${dailyWeatherSummary?.temp.toString().substring(0, 2)}°C',
                ),
                InfoCard(
                  label: 'Humidiy',
                  value: '${dailyWeatherSummary?.humidity}%',
                ),
              ],
            ).pad(15.r),
          ),
        ],
      ).pxy(x: 16.r),
    );
  }
}
