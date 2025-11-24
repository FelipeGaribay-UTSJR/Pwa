// Pre-loaded currency rates (updated values would come from Firebase when online)
class CurrencyData {
  static Map<String, Map<String, dynamic>> offlineRates = {
    'USD': {
      'name': 'Dólar Americano',
      'rate': 1.0,
      'symbol': '\$',
      'flag': '🇺🇸',
    },
    'EUR': {
      'name': 'Euro',
      'rate': 0.92,
      'symbol': '€',
      'flag': '🇪🇺',
    },
    'GBP': {
      'name': 'Libra Esterlina',
      'rate': 0.79,
      'symbol': '£',
      'flag': '🇬🇧',
    },
    'JPY': {
      'name': 'Yen Japonés',
      'rate': 149.5,
      'symbol': '¥',
      'flag': '🇯🇵',
    },
    'CNY': {
      'name': 'Yuan Chino',
      'rate': 7.18,
      'symbol': '¥',
      'flag': '🇨🇳',
    },
    'MXN': {
      'name': 'Peso Mexicano',
      'rate': 17.2,
      'symbol': '\$',
      'flag': '🇲🇽',
    },
    'BRL': {
      'name': 'Real Brasileño',
      'rate': 4.95,
      'symbol': 'R\$',
      'flag': '🇧🇷',
    },
    'ARS': {
      'name': 'Peso Argentino',
      'rate': 349.5,
      'symbol': '\$',
      'flag': '🇦🇷',
    },
    'COP': {
      'name': 'Peso Colombiano',
      'rate': 3950.0,
      'symbol': '\$',
      'flag': '🇨🇴',
    },
    'CLP': {
      'name': 'Peso Chileno',
      'rate': 920.0,
      'symbol': '\$',
      'flag': '🇨🇱',
    },
  };

  static DateTime lastUpdate = DateTime.now().subtract(const Duration(days: 1));

  static void updateRates(Map<String, Map<String, dynamic>> newRates) {
    offlineRates = newRates;
    lastUpdate = DateTime.now();
  }

  static bool isDataStale() {
    return DateTime.now().difference(lastUpdate).inDays > 1;
  }
}








