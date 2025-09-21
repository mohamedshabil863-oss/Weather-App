/// Defines the custom weather conditions for the app.
enum WeatherType {
  thunderstorm,
  rain,
  rainWithSun, // Specifically for showers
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