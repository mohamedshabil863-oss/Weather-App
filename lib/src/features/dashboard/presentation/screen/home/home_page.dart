// ignore_for_file: avoid_dynamic_calls

import 'package:weather_app/imports_bindings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  @override
  void initState() {
    context.read<HomeCubit>().getWeatherForecast();
    super.initState();
  }

  final temp = '19';

  /// Using ValueNotifier instead of setState
  final ValueNotifier<bool> _showAll = ValueNotifier(false);

  @override
  void dispose() {
    _showAll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// City
              Text(
                'Dhaka, Bangladesh',
                style: AppStyles.text28Px.w700.light,
                textAlign: TextAlign.center,
              ).pOnly(top: 40.r).center,

              /// Date
              Text(
                'Wednesday, 25 May',
                style: AppStyles.text16Px.w400.light,
              ).pOnly(top: 5.r, bottom: 10.r).center,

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

              30.verticalSpace,

              /// Next days header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Next 6 Days',
                    style: AppStyles.text14Px.w600.light,
                  ),
                  GestureDetector(
                    onTap: () {
                      _showAll.value =
                          !_showAll.value; // toggle without setState
                    },
                    child: ValueListenableBuilder<bool>(
                      valueListenable: _showAll,
                      builder: (context, showAll, _) {
                        return Text(
                          showAll ? 'Show Less' : 'See All',
                          style: AppStyles.text12Px.w400.light,
                        );
                      },
                    ),
                  ),
                ],
              ),

              10.verticalSpace,

              /// Forecast list with animation
              ValueListenableBuilder<bool>(
                valueListenable: _showAll,
                builder: (context, showAll, _) {
                  return AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    child: Column(
                      children: [
                        /// First row (always visible)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(3, (index) {
                            return Expanded(
                              child: ForcastListItem(
                                day: 'Day ${index + 1}',
                                icon: '',
                                temp: temp,
                              ).pxy(x: 5),
                            );
                          }),
                        ),

                        /// Second row (only visible if showAll == true)
                        if (showAll) ...[
                          10.verticalSpace,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(3, (index) {
                              return Expanded(
                                child: ForcastListItem(
                                  day: 'Day ${index + 4}',
                                  icon: '',
                                  temp: temp,
                                ).pxy(x: 5),
                              );
                            }),
                          ),
                        ],
                      ],
                    ),
                  );
                },
              ),
              80.verticalSpace,
            ],
          ).center.pxy(x: 16.r),
        ),
      ),
    );
  }
}
