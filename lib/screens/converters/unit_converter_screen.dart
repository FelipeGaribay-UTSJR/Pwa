import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:multi_converter_pwa/models/converter_models.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromUnit = 'metro';
  String _toUnit = 'kilómetro';
  Category _selectedCategory = Category.length;

  final Map<Category, Map<String, double>> _conversionFactors = {
    Category.length: {
      'metro': 1.0,
      'kilómetro': 0.001,
      'centímetro': 100.0,
      'milímetro': 1000.0,
      'milla': 0.000621371,
      'pie': 3.28084,
      'pulgada': 39.3701,
      'yarda': 1.09361,
    },
    Category.weight: {
      'gramo': 1.0,
      'kilogramo': 0.001,
      'libra': 0.00220462,
      'onza': 0.035274,
      'tonelada': 0.000001,
    },
    Category.volume: {
      'litro': 1.0,
      'mililitro': 1000.0,
      'galón': 0.264172,
      'onza fluida': 33.814,
      'taza': 4.22675,
      'pinta': 2.11338,
    },
    Category.time: {
      'segundo': 1.0,
      'minuto': 0.0166667,
      'hora': 0.000277778,
      'día': 0.0000115741,
      'semana': 0.0000016534,
      'mes': 0.000000380265,
      'año': 0.0000000316881,
    },
  };

  List<String> get availableUnits {
    return _conversionFactors[_selectedCategory]!.keys.toList();
  }

  void _convert() {
    if (_fromController.text.isEmpty) return;
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    final fromFactor = _conversionFactors[_selectedCategory]![_fromUnit] ?? 1.0;
    final toFactor = _conversionFactors[_selectedCategory]![_toUnit] ?? 1.0;
    
    final baseValue = fromValue / fromFactor;
    final convertedValue = baseValue * toFactor;
    
    _toController.text = convertedValue.toStringAsFixed(6);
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
        title: const Text('Convertidor de Unidades'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Category selector
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: Category.values.map((category) {
                return FilterChip(
                  label: Text(_getCategoryName(category)),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = category;
                      _fromUnit = availableUnits.first;
                      _toUnit = availableUnits[1];
                      _fromController.clear();
                      _toController.clear();
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            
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
                              hintText: 'Ingresa valor',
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
                            items: availableUnits.map((unit) {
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
                            items: availableUnits.map((unit) {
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

  String _getCategoryName(Category category) {
    switch (category) {
      case Category.length:
        return 'Longitud';
      case Category.weight:
        return 'Peso';
      case Category.volume:
        return 'Volumen';
      case Category.time:
        return 'Tiempo';
    }
  }
}



import 'package:flutter/material.dart';
import 'package:multi_converter_pwa/models/converter_models.dart';

class UnitConverterScreen extends StatefulWidget {
  const UnitConverterScreen({super.key});

  @override
  State<UnitConverterScreen> createState() => _UnitConverterScreenState();
}

class _UnitConverterScreenState extends State<UnitConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromUnit = 'metros';
  String _toUnit = 'kilómetros';
  Category _selectedCategory = Category.length;

  final Map<Category, Map<String, double>> _conversionFactors = {
    Category.length: {
      'metro': 1.0,
      'kilómetro': 0.001,
      'centímetro': 100.0,
      'milímetro': 1000.0,
      'milla': 0.000621371,
      'pie': 3.28084,
      'pulgada': 39.3701,
      'yarda': 1.09361,
    },
    Category.weight: {
      'gramo': 1.0,
      'kilogramo': 0.001,
      'libra': 0.00220462,
      'onza': 0.035274,
      'tonelada': 0.000001,
    },
    Category.volume: {
      'litro': 1.0,
      'mililitro': 1000.0,
      'galón': 0.264172,
      'onza fluida': 33.814,
      'taza': 4.22675,
      'pinta': 2.11338,
    },
    Category.time: {
      'segundo': 1.0,
      'minuto': 0.0166667,
      'hora': 0.000277778,
      'día': 0.0000115741,
      'semana': 0.0000016534,
      'mes': 0.000000380265,
      'año': 0.0000000316881,
    },
  };

  List<String> get availableUnits {
    return _conversionFactors[_selectedCategory]!.keys.toList();
  }

  void _convert() {
    if (_fromController.text.isEmpty) return;
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    final fromFactor = _conversionFactors[_selectedCategory]![_fromUnit] ?? 1.0;
    final toFactor = _conversionFactors[_selectedCategory]![_toUnit] ?? 1.0;
    
    final baseValue = fromValue / fromFactor;
    final convertedValue = baseValue * toFactor;
    
    _toController.text = convertedValue.toStringAsFixed(6);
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
        title: const Text('Convertidor de Unidades'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Category selector
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.center,
              children: Category.values.map((category) {
                return FilterChip(
                  label: Text(_getCategoryName(category)),
                  selected: _selectedCategory == category,
                  onSelected: (selected) {
                    setState(() {
                      _selectedCategory = category;
                      _fromUnit = availableUnits.first;
                      _toUnit = availableUnits[1];
                      _fromController.clear();
                      _toController.clear();
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            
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
                              hintText: 'Ingresa valor',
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
                            items: availableUnits.map((unit) {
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
                            items: availableUnits.map((unit) {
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

  String _getCategoryName(Category category) {
    switch (category) {
      case Category.length:
        return 'Longitud';
      case Category.weight:
        return 'Peso';
      case Category.volume:
        return 'Volumen';
      case Category.time:
        return 'Tiempo';
    }
  }
}


