import 'package:weather_app/imports_bindings.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({required this.label, required this.value, super.key});

  final String? value;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label ?? '',
          style: AppStyles.text12Px.w400.light,
        ),
        5.verticalSpace,
        Text(
          value ?? '',
          style: AppStyles.text20Px.w700.light,
        ),
      ],
    );
  }
}
