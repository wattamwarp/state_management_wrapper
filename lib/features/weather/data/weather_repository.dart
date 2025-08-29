import '../domain/weather.dart';

class WeatherRepository {
  Future<Weather> fetchWeather() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return Weather(
      city: 'San Francisco',
      temperature: 21.5,
      description: 'Sunny',
      icon: '☀️',
    );
  }
}

