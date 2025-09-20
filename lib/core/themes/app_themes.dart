

import 'package:weather_app/core/extensions/typography_extension.dart';
import 'package:weather_app/imports_bindings.dart';

///*
@immutable
sealed class AppThemes {
  ///* Set status bar color
  static void setSystemUIOverlay() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      // 🔵 Status bar settings
      statusBarColor: AppColors.light,
      statusBarIconBrightness: Brightness.dark, // or Brightness.light

      // 🟢 Navigation bar settings
      systemNavigationBarColor: AppColors.light,
      systemNavigationBarIconBrightness: Brightness.dark, // or Brightness.light

      // 🟣 Transparent bar options (if needed)
      // statusBarColor: Colors.transparent,
      // systemNavigationBarColor: Colors.transparent,
    ),
  );
}


  ///*
  static final light = ThemeData(
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.light,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: AppStyles.text16Px.w500.light,
        padding: const EdgeInsets.all(16),
        shape: const StadiumBorder(),
        backgroundColor: const Color(0xff3C284C),
        disabledBackgroundColor: const Color(0xffD4D0D8),
        foregroundColor: AppColors.light,
        disabledForegroundColor: AppColors.light,
      ),
    ),
    splashColor: Colors.transparent,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      titleTextStyle: AppStyles.text18Px.w500.dark.copyWith(
        fontWeight: FontWeight.w500,
      ),
      iconTheme: const IconThemeData(color: Colors.black),
      backgroundColor: AppColors.light,
      surfaceTintColor: AppColors.light,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      prefixStyle: AppStyles.text14Px.w400.kcolor(AppColors.dark),
      labelStyle: AppStyles.text14Px.w400.kcolor(AppColors.dark),
      hintStyle: AppStyles.text14Px.w400.kcolor(AppColors.hintB0AEB4),
      errorStyle: AppStyles.text14Px.w400.error,
      fillColor: AppColors.light,
      filled: true,
      contentPadding: const EdgeInsets.all(20),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey8A8A8A),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey8A8A8A),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      disabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey8A8A8A),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.errorEF5656),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.errorEF5656),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.dark,
    ),
    textTheme: TextTheme(displaySmall: AppStyles.text13Px.w400.dark),
  );

  ///*
  static final dark = ThemeData.dark().copyWith(
    scaffoldBackgroundColor: AppColors.light,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: AppStyles.text16Px.w500.light,
        padding: const EdgeInsets.all(16),
        shape: const StadiumBorder(),
        backgroundColor: const Color(0xff3C284C),
        disabledBackgroundColor: const Color(0xffD4D0D8),
        foregroundColor: AppColors.light,
        disabledForegroundColor: AppColors.light,
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      titleTextStyle: AppStyles.text18Px.w500.light,
      iconTheme: const IconThemeData(color: Colors.white),
      backgroundColor: AppColors.dark,
      surfaceTintColor: AppColors.dark,
      elevation: 0,
    ),
    splashColor: Colors.transparent,
    inputDecorationTheme: InputDecorationTheme(
      prefixStyle: AppStyles.text14Px.w400.kcolor(AppColors.dark),
      labelStyle: AppStyles.text14Px.w400.kcolor(AppColors.dark),
      hintStyle: AppStyles.text14Px.w400.kcolor(AppColors.grey8A8A8A),
      errorStyle: AppStyles.text14Px.w400.error,
      contentPadding: const EdgeInsets.all(20),
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey8A8A8A),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.grey8A8A8A),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.errorEF5656),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: AppColors.dark),
        borderRadius: BorderRadius.all(Radius.circular(40)),
      ),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.dark,
    ),
    textTheme: TextTheme(displaySmall: AppStyles.text13Px.w500.light),
  );
}
