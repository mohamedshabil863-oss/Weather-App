// ignore_for_file: public_member_api_docs



import 'package:weather_app/imports_bindings.dart';

///* For store global typography properties and methords
extension TextStyleX on TextStyle {
  //*Inter
  TextStyle get w100 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w100);
  TextStyle get w300 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w300);
  TextStyle get w400 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w400);
  TextStyle get w500 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w500);
  TextStyle get w600 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w600);
  TextStyle get w700 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w700);
  TextStyle get w800 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w800);
  TextStyle get w900 =>
      copyWith(fontFamily: 'Poppins', fontWeight: FontWeight.w900);

  //*Colors
  TextStyle get dark => copyWith(color: AppColors.dark);
  TextStyle get light => copyWith(color: AppColors.light);
  TextStyle get primary => copyWith(color: AppColors.primaryColorF1AE49);
  TextStyle get error => copyWith(color: AppColors.errorEF5656);
  TextStyle get placeHolder => copyWith(color: AppColors.hintB0AEB4);
  TextStyle get grey666666 => copyWith(color: AppColors.grey666666);
  TextStyle get purple735AFF => copyWith(color: AppColors.purple735AFF);

  //* Custom methords
  TextStyle kcolor(Color color) => copyWith(color: color);
  // Adaptive
  // TextStyle get adaptive => copyWith(fontSize: fontSize);
  // opacity methods
  TextStyle opacity(double opacity) =>
      copyWith(color: color?.withAlpha((255 * opacity).toInt()));
}
