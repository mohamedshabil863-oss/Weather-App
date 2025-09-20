import 'package:weather_app/imports_bindings.dart';

@immutable
final class HomeRepo {
  ///* This constructor body for creating singleton widget
  factory HomeRepo() => _authRepo ??= const HomeRepo._internel();

  //* This named constructor for create object for this class
  const HomeRepo._internel();

  //* This variable for store this class object globally
  static HomeRepo? _authRepo;

 
}
