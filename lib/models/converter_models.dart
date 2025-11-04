enum Category {
  length,
  weight,
  volume,
  time,
}

class CurrencyRate {
  final String code;
  final String name;
  final double rate; // Rate to USD

  CurrencyRate({
    required this.code,
    required this.name,
    required this.rate,
  });

  factory CurrencyRate.fromJson(Map<String, dynamic> json) {
    return CurrencyRate(
      code: json['code'] as String,
      name: json['name'] as String,
      rate: (json['rate'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
      'rate': rate,
    };
  }
}

class ConversionHistory {
  final String from;
  final String to;
  final double fromValue;
  final double toValue;
  final DateTime timestamp;
  final ConversionType type;

  ConversionHistory({
    required this.from,
    required this.to,
    required this.fromValue,
    required this.toValue,
    required this.timestamp,
    required this.type,
  });

  factory ConversionHistory.fromJson(Map<String, dynamic> json) {
    return ConversionHistory(
      from: json['from'] as String,
      to: json['to'] as String,
      fromValue: (json['fromValue'] as num).toDouble(),
      toValue: (json['toValue'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      type: ConversionType.values.firstWhere(
        (e) => e.toString() == json['type'],
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'from': from,
      'to': to,
      'fromValue': fromValue,
      'toValue': toValue,
      'timestamp': timestamp.toIso8601String(),
      'type': type.toString(),
    };
  }
}

enum ConversionType {
  units,
  currency,
  format,
  temperature,
}


