// lib/services/weather_service.dart
import 'package:flutter/widgets.dart';

abstract class WeatherService {
  Future<String> getWeather(String city);
}

class RealWeatherService implements WeatherService {
  @override
  Future<String> getWeather(String city) async {
    // Представим что это реальный API запрос
    await Future.delayed(Duration(seconds: 2));
    return 'Sunny in $city';
  }
}

class WeatherRepository {
  final WeatherService weatherService;

  WeatherRepository(this.weatherService);

  Future<String> getCityWeather(String city) async {
    if (city.isEmpty) {
      throw Exception('City name is empty');
    }
    return await weatherService.getWeather(city);
  }
}

class HelloWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('Привет, Мир!');
  }
}
