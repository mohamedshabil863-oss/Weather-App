// ignore_for_file: avoid_dynamic_calls, no_default_cases

import 'package:weather_app/core/widgets/dialogs/app_exit_confirmation_dialog.dart';
import 'package:weather_app/core/widgets/error/error_widget.dart';
import 'package:weather_app/imports_bindings.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  @override
  void initState() {
    fetch();
    days = FindNextDays().getNextSixDaysFormatted();
    super.initState();
  }

  List<String> days = [];

  /// Using ValueNotifier instead of setState
  final ValueNotifier<bool> _showAll = ValueNotifier(false);

  void fetch() {
    context.read<HomeCubit>().getWeatherForecast();
  }

  @override
  void dispose() {
    _showAll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false, // Prevents the app from closing immediately
      onPopInvoked: (bool didPop) {
        // didPop will be false since canPop is false
        if (didPop) return;
        showDialog<void>(
          context: context,
          builder: (context) {
            return const AppExitConfirmationDialog();
          },
        ); // Show your custom dialog
      },
      child: Scaffold(
        backgroundColor: AppColors.primaryColor,
        body: BlocBuilder<HomeCubit, HomeState>(
          buildWhen: (p, c) => p.weatherForecast != c.weatherForecast,
          builder: (context, state) {
            return state.weatherForecast.fold(
              () => const Center(
                child: CircularProgressIndicator(
                  color: AppColors.orangeE98B00,
                ),
              ),
              (t) => t.fold(
                (l) => l
                    .maybeWhen(
                      network: (_) => ErrorUi.network(onTap: fetch),
                      notFound: (_) => ErrorUi.notFound(onTap: fetch),
                      server: (_) => ErrorUi.server(onTap: fetch),
                      orElse: () => ErrorUi.notFound(onTap: fetch),
                    )
                    .pOnly(bottom: 100.r),
                (r) {
                  final processedData = state.processedWeatherData?.todaySummary;
                  return RefreshIndicator(
                    onRefresh: () => context
                        .read<HomeCubit>()
                        .getWeatherForecast(), // <-- Call your fetch method here
                    color: AppColors.orangeE98B00,
                    backgroundColor: AppColors.primaryColor,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// City
                          Text(
                            state.processedWeatherData?.cityName ?? '',
                            style: AppStyles.text28Px.w700.light,
                            textAlign: TextAlign.center,
                          ).pOnly(top: 80.r).center,

                          /// Date
                          Text(
                            DateTime.now().EEEdMMM,
                            style: AppStyles.text16Px.w400.light,
                          ).pOnly(top: 5.r, bottom: 10.r).center,

                          /// Weather icon
                          Image.asset(
                            getImageForWeatherType(processedData?.weatherType),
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
                                      '${processedData?.windSpeed.toString().substring(0, 3)}km/h',
                                ),
                                InfoCard(
                                  label: 'Temp',
                                  value:
                                      '${processedData?.temp.toString().substring(0, 2)}°C',
                                ),
                                InfoCard(
                                  label: 'Humidiy',
                                  value:
                                      '${processedData?.humidity}%',
                                ),
                              ],
                            ).pad(15.r),
                          ),
                          30.verticalSpace,

                          /// Next days data widget
                          _nextSixDaysDataWidget(
                            dailyWeatherSummary: state.dailyWeatherSummary,
                          ),
                          80.verticalSpace,
                        ],
                      ).center.pxy(x: 16.r),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  ///* Next 6 Days Data Widget
  Widget _nextSixDaysDataWidget({
    required List<DailyWeatherSummary>? dailyWeatherSummary,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Next 6 Days',
              style: AppStyles.text14Px.w600.light,
            ),
            GestureDetector(
              onTap: () {
                _showAll.value = !_showAll.value; // toggle without setState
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
                          dailyWeatherSummary: dailyWeatherSummary?[index],
                          day: days[index],
                          temp: dailyWeatherSummary?[index].temp.toString(),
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
                            dailyWeatherSummary:
                                dailyWeatherSummary?[index + 3],
                            day: days[index + 3],
                            temp:
                                dailyWeatherSummary?[index + 3].temp.toString(),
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
      ],
    );
  }
}
