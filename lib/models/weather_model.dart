class CurrentWeather {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final String condition;
  final String description;
  final int humidity;
  final double windSpeed;
  final int pressure;
  final int visibility;
  final DateTime timestamp;

  CurrentWeather({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.visibility,
    required this.timestamp,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json, String cityName, String country) {
    final current = json['current'];
    final hourly = json['hourly'];
    
    // Get visibility from hourly data (taking the first hour as approximation)
    final visibility = (hourly['visibility'] as List).isNotEmpty 
        ? (hourly['visibility'][0] as num).toInt() 
        : 10000;

    return CurrentWeather(
      cityName: cityName,
      country: country,
      temperature: (current['temperature_2m'] as num).toDouble(),
      feelsLike: (current['apparent_temperature'] as num).toDouble(),
      condition: _getConditionFromWmoCode(current['weather_code']),
      description: _getDescriptionFromWmoCode(current['weather_code']),
      humidity: (current['relative_humidity_2m'] as num).toInt(),
      windSpeed: (current['wind_speed_10m'] as num).toDouble(),
      pressure: (current['surface_pressure'] as num).toInt(),
      visibility: visibility,
      timestamp: DateTime.now(),
    );
  }

  static String _getConditionFromWmoCode(int code) {
    if (code == 0) return 'Clear';
    if (code >= 1 && code <= 3) return 'Clouds';
    if (code >= 45 && code <= 48) return 'Fog';
    if (code >= 51 && code <= 67) return 'Rain';
    if (code >= 71 && code <= 77) return 'Snow';
    if (code >= 80 && code <= 82) return 'Rain';
    if (code >= 85 && code <= 86) return 'Snow';
    if (code >= 95 && code <= 99) return 'Thunderstorm';
    return 'Clear';
  }

  static String _getDescriptionFromWmoCode(int code) {
    switch (code) {
      case 0: return 'cielo claro';
      case 1: return 'mayormente claro';
      case 2: return 'parcialmente nublado';
      case 3: return 'nublado';
      case 45: return 'niebla';
      case 48: return 'niebla con escarcha';
      case 51: return 'llovizna ligera';
      case 53: return 'llovizna moderada';
      case 55: return 'llovizna densa';
      case 61: return 'lluvia ligera';
      case 63: return 'lluvia moderada';
      case 65: return 'lluvia fuerte';
      case 71: return 'nevada ligera';
      case 73: return 'nevada moderada';
      case 75: return 'nevada fuerte';
      case 95: return 'tormenta eléctrica';
      default: return 'clima variable';
    }
  }

  // Demo data for testing without API
  factory CurrentWeather.demo(String cityName) {
    return CurrentWeather(
      cityName: cityName,
      country: 'MX',
      temperature: 22.5,
      feelsLike: 21.0,
      condition: 'Clear',
      description: 'cielo claro',
      humidity: 65,
      windSpeed: 3.5,
      pressure: 1013,
      visibility: 10000,
      timestamp: DateTime.now(),
    );
  }
}

class WeatherForecast {
  final DateTime date;
  final double tempMax;
  final double tempMin;
  final String condition;
  final String description;
  final int humidity;

  WeatherForecast({
    required this.date,
    required this.tempMax,
    required this.tempMin,
    required this.condition,
    required this.description,
    required this.humidity,
  });

  factory WeatherForecast.fromJson(Map<String, dynamic> daily, int index) {
    final dateStr = daily['time'][index];
    final maxTemp = (daily['temperature_2m_max'][index] as num).toDouble();
    final minTemp = (daily['temperature_2m_min'][index] as num).toDouble();
    final code = daily['weather_code'][index] as int;
    
    return WeatherForecast(
      date: DateTime.parse(dateStr),
      tempMax: maxTemp,
      tempMin: minTemp,
      condition: CurrentWeather._getConditionFromWmoCode(code),
      description: CurrentWeather._getDescriptionFromWmoCode(code),
      humidity: 0, // Daily humidity not always available in basic view
    );
  }

  static List<WeatherForecast> demo() {
    final now = DateTime.now();
    return List.generate(5, (index) {
      return WeatherForecast(
        date: now.add(Duration(days: index + 1)),
        tempMax: 25.0 + index,
        tempMin: 15.0 + index,
        condition: index % 2 == 0 ? 'Clear' : 'Clouds',
        description: index % 2 == 0 ? 'cielo claro' : 'nubes dispersas',
        humidity: 60 + index * 2,
      );
    });
  }
}
