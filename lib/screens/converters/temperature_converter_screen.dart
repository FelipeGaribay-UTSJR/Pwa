import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TemperatureConverterScreen extends StatefulWidget {
  const TemperatureConverterScreen({super.key});

  @override
  State<TemperatureConverterScreen> createState() => _TemperatureConverterScreenState();
}

class _TemperatureConverterScreenState extends State<TemperatureConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromUnit = 'Celsius';
  String _toUnit = 'Fahrenheit';

  final List<String> _units = ['Celsius', 'Fahrenheit', 'Kelvin'];

  void _convert() {
    if (_fromController.text.isEmpty) {
      _toController.clear();
      return;
    }
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    double convertedValue = 0.0;
    
    // Convert to Celsius first
    double celsiusValue = _toCelsius(fromValue, _fromUnit);
    
    // Convert from Celsius to target unit
    convertedValue = _fromCelsius(celsiusValue, _toUnit);
    
    _toController.text = convertedValue.toStringAsFixed(2);
  }

  double _toCelsius(double value, String fromUnit) {
    switch (fromUnit) {
      case 'Celsius':
        return value;
      case 'Fahrenheit':
        return (value - 32) * 5 / 9;
      case 'Kelvin':
        return value - 273.15;
      default:
        return value;
    }
  }

  double _fromCelsius(double celsiusValue, String toUnit) {
    switch (toUnit) {
      case 'Celsius':
        return celsiusValue;
      case 'Fahrenheit':
        return (celsiusValue * 9 / 5) + 32;
      case 'Kelvin':
        return celsiusValue + 273.15;
      default:
        return celsiusValue;
    }
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertidor de Temperatura'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // From input
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Desde',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _fromController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Ingresa temperatura',
                            ),
                            onChanged: (_) => _convert(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 150,
                          child: DropdownButton<String>(
                            value: _fromUnit,
                            isExpanded: true,
                            items: _units.map((unit) {
                              return DropdownMenuItem(
                                value: unit,
                                child: Text(unit),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _fromUnit = value!;
                              });
                              _convert();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Swap button
            IconButton(
              icon: const Icon(Icons.swap_vert, size: 40),
              onPressed: () {
                setState(() {
                  final temp = _fromUnit;
                  _fromUnit = _toUnit;
                  _toUnit = temp;
                });
                _convert();
              },
            ),
            
            // To output
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'A',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _toController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              filled: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.copy),
                          tooltip: 'Copiar resultado',
                          onPressed: () {
                            if (_toController.text.isNotEmpty) {
                              Clipboard.setData(ClipboardData(text: _toController.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Copiado al portapapeles'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 150,
                          child: DropdownButton<String>(
                            value: _toUnit,
                            isExpanded: true,
                            items: _units.map((unit) {
                              return DropdownMenuItem(
                                value: unit,
                                child: Text(unit),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _toUnit = value!;
                              });
                              _convert();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}




import 'package:flutter/material.dart';

class TemperatureConverterScreen extends StatefulWidget {
  const TemperatureConverterScreen({super.key});

  @override
  State<TemperatureConverterScreen> createState() => _TemperatureConverterScreenState();
}

class _TemperatureConverterScreenState extends State<TemperatureConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromUnit = 'Celsius';
  String _toUnit = 'Fahrenheit';

  final List<String> _units = ['Celsius', 'Fahrenheit', 'Kelvin'];

  void _convert() {
    if (_fromController.text.isEmpty) {
      _toController.clear();
      return;
    }
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    double convertedValue = 0.0;
    
    // Convert to Celsius first
    double celsiusValue = _toCelsius(fromValue, _fromUnit);
    
    // Convert from Celsius to target unit
    convertedValue = _fromCelsius(celsiusValue, _toUnit);
    
    _toController.text = convertedValue.toStringAsFixed(2);
  }

  double _toCelsius(double value, String fromUnit) {
    switch (fromUnit) {
      case 'Celsius':
        return value;
      case 'Fahrenheit':
        return (value - 32) * 5 / 9;
      case 'Kelvin':
        return value - 273.15;
      default:
        return value;
    }
  }

  double _fromCelsius(double celsiusValue, String toUnit) {
    switch (toUnit) {
      case 'Celsius':
        return celsiusValue;
      case 'Fahrenheit':
        return (celsiusValue * 9 / 5) + 32;
      case 'Kelvin':
        return celsiusValue + 273.15;
      default:
        return celsiusValue;
    }
  }

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertidor de Temperatura'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // From input
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Desde',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _fromController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Ingresa temperatura',
                            ),
                            onChanged: (_) => _convert(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 150,
                          child: DropdownButton<String>(
                            value: _fromUnit,
                            isExpanded: true,
                            items: _units.map((unit) {
                              return DropdownMenuItem(
                                value: unit,
                                child: Text(unit),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _fromUnit = value!;
                              });
                              _convert();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            // Swap button
            IconButton(
              icon: const Icon(Icons.swap_vert, size: 40),
              onPressed: () {
                setState(() {
                  final temp = _fromUnit;
                  _fromUnit = _toUnit;
                  _toUnit = temp;
                });
                _convert();
              },
            ),
            
            // To output
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'A',
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _toController,
                            readOnly: true,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              filled: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 150,
                          child: DropdownButton<String>(
                            value: _toUnit,
                            isExpanded: true,
                            items: _units.map((unit) {
                              return DropdownMenuItem(
                                value: unit,
                                child: Text(unit),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _toUnit = value!;
                              });
                              _convert();
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


