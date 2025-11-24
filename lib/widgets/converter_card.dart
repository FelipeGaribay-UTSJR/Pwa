import 'package:flutter/material.dart';
import 'package:multi_converter_pwa/screens/home_screen.dart';
import 'package:multi_converter_pwa/screens/converters/unit_converter_screen.dart';
import 'package:multi_converter_pwa/screens/converters/currency_converter_screen.dart';
import 'package:multi_converter_pwa/screens/converters/format_converter_screen.dart';
import 'package:multi_converter_pwa/screens/converters/temperature_converter_screen.dart';
import 'package:multi_converter_pwa/screens/phrase_translator_screen.dart';
import 'package:multi_converter_pwa/screens/weather_screen.dart';

class ConverterCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final ConverterType converterType;

  const ConverterCard({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
    required this.converterType,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _navigateToConverter(context),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: color),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToConverter(BuildContext context) {
    Widget destination;
    
    switch (converterType) {
      case ConverterType.units:
        destination = const UnitConverterScreen();
        break;
      case ConverterType.currency:
        destination = const CurrencyConverterScreen();
        break;
      case ConverterType.format:
        destination = const FormatConverterScreen();
        break;
      case ConverterType.temperature:
        destination = const TemperatureConverterScreen();
        break;
      case ConverterType.translator:
        destination = const PhraseTranslatorScreen();
        break;
      case ConverterType.weather:
        destination = const WeatherScreen();
        break;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => destination),
    );
  }
}


