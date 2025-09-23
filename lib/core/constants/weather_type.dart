/// Defines the custom weather conditions for the app.
enum WeatherType {
  thunderstorm,
  rain,
  rainWithSun,
  sun,
  cloudy,
}

/// A helper function that takes the weather ID from the OpenWeatherMap API
/// and maps it to our simple, custom [WeatherType] enum.
WeatherType getWeatherTypeFromId(int weatherId) {
  // 2xx codes = Thunderstorm
  if (weatherId >= 200 && weatherId < 300) {
    return WeatherType.thunderstorm;
  }
  // 520-531 codes specifically refer to "shower rain"
  if (weatherId >= 520 && weatherId <= 531) {
    return WeatherType.rainWithSun;
  }
  // 3xx (Drizzle) and 5xx (Rain) codes
  if (weatherId >= 300 && weatherId < 600) {
    return WeatherType.rain;
  }
  // 800 is the code for a clear sky
  if (weatherId == 800) {
    return WeatherType.sun;
  }
  // All 8xx codes greater than 800 are cloudy
  if (weatherId > 800 && weatherId < 900) {
    return WeatherType.cloudy;
  }
  // As a fallback, default to cloudy for any other codes
  return WeatherType.cloudy;
}


/// A helper function that returns the local image asset path for a given WeatherType.
String getImageForWeatherType(WeatherType? type) {
  switch (type) {
    case WeatherType.sun:
      // Recommended filename: 'sun.png'
      return 'assets/images/png/sun.png'; 
    case WeatherType.cloudy:
      return 'assets/images/png/cloudy.png';
    case WeatherType.rain:
       // Recommended filename: 'rain.png'
      return 'assets/images/png/rain.png';
    case WeatherType.rainWithSun:
      return 'assets/images/png/rain_with_sun.png';
    case WeatherType.thunderstorm:
      return 'assets/images/png/thunderstorm.png';
    // ignore: no_default_cases
    default:
      // A safe default image
      return 'assets/images/png/cloudy.png'; 
  }
}
