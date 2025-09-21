
import 'package:geocoding/geocoding.dart';
import 'package:weather_app/imports_bindings.dart';

///
class LocationService {
  //* This constructor body for creating singleton widget
  /// For handling location services eg: [Fetch Current Location]
  factory LocationService() {
    _instance ??= LocationService._internel();
    return _instance!;
  }

  //* This named constructor for create object for this class
  LocationService._internel();

  //* This variable for store this class object globally
  static LocationService? _instance;

  final String _errorMsg = 'Location permissions are denied';

  ///*For fetch current location
  Future<Position> getPostion() async {
    //*Handling hasn't connection
    try {
      final permission = await handlePermission();
      if (permission) {
        return Geolocator.getCurrentPosition();
      } else {
        throw ApiException.unknown(msg: _errorMsg);
      }
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException.unknown(msg: _errorMsg);
    }
  }

  //* Handling location permisiion
  Future<bool> handlePermission() async {
    var permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.whileInUse ||
        permission == LocationPermission.always) {
      return true;
    }

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.whileInUse ||
          permission == LocationPermission.always) {
        return true;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      return false;
    }

    return false;
  }


  ///* Get Location Name fetching Method
  Future<String> getLocationName(double latitude, double longitude) async {
    try {
      // Use the geocoding package to reverse geocode the coordinates
      final placemarks = await placemarkFromCoordinates(latitude, longitude);

      // Check if any placemarks were found
      if (placemarks.isNotEmpty) {
        // Get the first placemark from the list
        final place = placemarks[0];

        // You can access different parts of the address.
        // Here, we're combining the city (locality) and country.
        // Other useful properties: place.street, place.postalCode, place.administrativeArea (state)
        final city = place.locality ?? '';
        final country = place.country ?? '';

        // Return a formatted string, handling cases where one part might be missing
        if (city.isNotEmpty && country.isNotEmpty) {
          return '$city, $country';
        } else {
          return city.isNotEmpty ? city : country;
        }
      } else {
        return 'No address found for coordinates';
      }
    } catch (e) {
      debugPrint('Error getting location name: $e');
      return 'Error finding location';
    }
  }
}
