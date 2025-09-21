import 'package:weather_app/imports_bindings.dart';
import 'package:weather_app/src/features/dashboard/presentation/screen/home/home_detail_page.dart';

class ForcastListItem extends StatelessWidget {
  const ForcastListItem({
    required this.day,
    required this.icon,
    required this.temp,
    super.key,
  });

  final String? day;
  final String? temp;
  final String? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push(const HomeDetailPage()),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.dartOrengeColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Column(
              children: [
                Text(
                  'Sunday',
                  style: AppStyles.text12Px.w600.light,
                ),
                5.verticalSpace,
                Text(
                  '29',
                  style: AppStyles.text20Px.w700.light,
                ),
              ],
            ),
            Image.asset(
              'assets/images/png/thunderstorm.png',
              height: 35.w,
              width: 35.w,
            ),
          ],
        ).pad(10),
      ),
    );
  }
}
