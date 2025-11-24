import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:multi_converter_pwa/models/weather_model.dart';

class WeatherService {
  static const String _geocodingUrl = 'https://geocoding-api.open-meteo.com/v1/search';
  static const String _weatherUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<Map<String, dynamic>> _getCoordinates(String cityName) async {
    try {
      final url = Uri.parse('$_geocodingUrl?name=$cityName&count=1&language=es&format=json');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['results'] != null && (data['results'] as List).isNotEmpty) {
          return data['results'][0];
        } else {
          throw Exception('Ciudad no encontrada');
        }
      } else {
        throw Exception('Error al buscar la ciudad');
      }
    } catch (e) {
      throw Exception('Error de conexión: $e');
    }
  }

  Future<CurrentWeather> getCurrentWeather(String cityName) async {
    try {
      // 1. Get coordinates
      final locationData = await _getCoordinates(cityName);
      final lat = locationData['latitude'];
      final lon = locationData['longitude'];
      final name = locationData['name'];
      final country = locationData['country'] ?? '';

      // 2. Get weather data
      final url = Uri.parse(
        '$_weatherUrl?latitude=$lat&longitude=$lon&current=temperature_2m,relative_humidity_2m,apparent_temperature,weather_code,surface_pressure,wind_speed_10m&hourly=visibility&timezone=auto',
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return CurrentWeather.fromJson(data, name, country);
      } else {
        throw Exception('Error al obtener el clima');
      }
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<List<WeatherForecast>> getForecast(String cityName) async {
    try {
      // 1. Get coordinates
      final locationData = await _getCoordinates(cityName);
      final lat = locationData['latitude'];
      final lon = locationData['longitude'];

      // 2. Get forecast data
      final url = Uri.parse(
        '$_weatherUrl?latitude=$lat&longitude=$lon&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto',
      );
      
      final response = await http.get(url);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final daily = data['daily'];
        final List<WeatherForecast> forecasts = [];
        
        // Open-Meteo returns arrays for each property
        final count = (daily['time'] as List).length;
        // Take up to 5 days
        final limit = count > 5 ? 5 : count;
        
        for (int i = 0; i < limit; i++) {
          forecasts.add(WeatherForecast.fromJson(daily, i));
        }
        
        return forecasts;
      } else {
        throw Exception('Error al obtener el pronóstico');
      }
    } catch (e) {
      throw Exception(e.toString().replaceAll('Exception: ', ''));
    }
  }

  String getWeatherIcon(String condition) {
    switch (condition.toLowerCase()) {
      case 'clear':
        return '☀️';
      case 'clouds':
        return '☁️';
      case 'rain':
      case 'drizzle':
        return '🌧️';
      case 'thunderstorm':
        return '⛈️';
      case 'snow':
        return '❄️';
      case 'mist':
      case 'fog':
      case 'haze':
        return '🌫️';
      default:
        return '🌤️';
    }
  }
}
