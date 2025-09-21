import 'package:weather_app/imports_bindings.dart';
import 'package:weather_app/src/features/dashboard/presentation/screen/home/home_detail_page.dart';

class ForcastListItem extends StatelessWidget {
  const ForcastListItem({
    required this.day,
    required this.temp,
    required this.dailyWeatherSummary,
    super.key,
  });

  final String? day;
  final String? temp;
  final DailyWeatherSummary? dailyWeatherSummary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(
        HomeDetailPage(dailyWeatherSummary: dailyWeatherSummary, day: day),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.dartOrengeColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day != null ? day!.split(',')[0] : '',
              style: AppStyles.text12Px.w600.light,
            ),
            5.verticalSpace,
            Text(
              '$temp°C',
              style: AppStyles.text14Px.w700.light,
            ),
          ],
        ).pad(10),
      ),
    );
  }
}
