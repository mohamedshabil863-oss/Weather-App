import 'package:weather_app/imports_bindings.dart';
import 'package:weather_app/src/app/view/view.dart';

///* First widget integrating
class App extends StatelessWidget {
  ///*
  const App({super.key});

  ///* For getting navigation status globally
  ///* eg:context,current state...
  static GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Sizer.init(
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => SplashCubit()),
          BlocProvider(create: (_) => HomeCubit()),
        ],
        child: MaterialApp(
              navigatorKey: navKey,
              debugShowCheckedModeBanner: false,
              theme: AppThemes.light,
              darkTheme: AppThemes.dark,
              home: const SplashView(),
            ),
      ),
    );
  }
}
