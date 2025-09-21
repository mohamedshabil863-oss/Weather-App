# Flutter Weather App

A clean, modern, and location-aware weather application built with Flutter. This app provides real-time weather data, a 6-day forecast, and detailed daily insights, all presented in a beautiful, dark-themed UI.
This project was developed as part of a technical assessment, demonstrating best practices in Flutter development, including state management with BLoC, clean architecture principles, and a component-based UI structure.

🌟 ### Features
Current Weather Overview: Instantly view the current temperature, weather condition, and key metrics like wind speed, humidity, and pressure for your location.

Automatic Location Detection: The app requires location permission to automatically fetch the user's current position, providing relevant, up-to-the-minute weather data.

6-Day Forecast: Plan ahead with a summarized forecast for the next six days, showing the expected weather, icon, and high/low temperatures.

Detailed Daily View: Tap on any day in the forecast to navigate to a detailed screen showing hourly data and daily averages for humidity, wind, and pressure.

Dynamic UI: The app's UI features custom icons that change based on the weather conditions (e.g., sun, rain, clouds, thunderstorm).

Pull-to-Refresh: Easily refresh the weather data with a simple pull-down gesture.

📸 ### Screenshots
![Splash UI image](https://app_screenshots/WhatsApp Image 2025-09-22 at 12.27.45 AM (1).jpeg)


🛠️ ### Tech Stack & Architecture
This project follows clean architecture principles, separating the application into distinct layers (Data, Domain, Presentation) for better maintainability and scalability.

Framework: Flutter

Language: Dart

State Management: BLoC (Cubit) - For predictable and scalable state management.

Networking: Dio - A powerful and reliable HTTP client for API requests.

Data Modeling: Freezed - For creating robust, immutable data models and state classes.

Error Handling: Dartz - For functional programming patterns (Either) to handle success and failure states gracefully.

Location Services: Geolocator - To fetch the user's current geographical location.

🚀 ### Getting Started
Follow these instructions to get a copy of the project up and running on your local machine for development and testing purposes.

#### Prerequisites
You must have the Flutter SDK installed on your machine. For instructions, see the official Flutter documentation.

#### Installation
Clone the repository:

git clone [https://github.com/your-username/Weather-App.git](https://github.com/your-username/Weather-App.git)
cd Weather-App

Install dependencies:

flutter pub get

Add Your API Key:
This project requires an API key from OpenWeatherMap.

Go to lib/src/features/dashboard/data/repository/home_repo.dart.

Find the following line:

const apiKey = 'YOUR_API_KEY';

Replace 'YOUR_API_KEY' with the key you obtained from your OpenWeatherMap account.

Run the Build Runner:
This project uses freezed for code generation. Run the following command to generate the necessary files:

```ruby
flutter pub run build_runner build --delete-conflicting-outputs
```

Run the application:

flutter run

👤 Author
Mohamed Shabil Babu PP

GitHub: [Mohamed Shabil](https://github.com/mohamedshabil863-oss)
LinkedIn: [Mohamed Shabil Babu PP ](https://www.linkedin.com/in/shabil-babu/)