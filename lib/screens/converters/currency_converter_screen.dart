import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:multi_converter_pwa/services/local_storage_service.dart';
import 'package:multi_converter_pwa/models/converter_models.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';
  
  final Map<String, CurrencyRate> _currencies = {
    'USD': CurrencyRate(code: 'USD', name: 'Dólar Americano', rate: 1.0),
    'EUR': CurrencyRate(code: 'EUR', name: 'Euro', rate: 0.92),
    'GBP': CurrencyRate(code: 'GBP', name: 'Libra Esterlina', rate: 0.79),
    'JPY': CurrencyRate(code: 'JPY', name: 'Yen Japonés', rate: 149.5),
    'CNY': CurrencyRate(code: 'CNY', name: 'Yuan Chino', rate: 7.18),
    'MXN': CurrencyRate(code: 'MXN', name: 'Peso Mexicano', rate: 17.2),
    'BRL': CurrencyRate(code: 'BRL', name: 'Real Brasileño', rate: 4.95),
    'ARS': CurrencyRate(code: 'ARS', name: 'Peso Argentino', rate: 349.5),
    'COP': CurrencyRate(code: 'COP', name: 'Peso Colombiano', rate: 3950.0),
    'CLP': CurrencyRate(code: 'CLP', name: 'Peso Chileno', rate: 920.0),
  };

  @override
  void initState() {
    super.initState();
    _loadOfflineRates();
  }

  Future<void> _loadOfflineRates() async {
    final data = LocalStorageService.getCurrencyData();
    if (data != null) {
      // Update rates from storage
      setState(() {
        // Rates would be loaded here
      });
    }
  }

  void _convert() {
    if (_fromController.text.isEmpty) return;
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    final fromRate = _currencies[_fromCurrency]?.rate ?? 1.0;
    final toRate = _currencies[_toCurrency]?.rate ?? 1.0;
    
    // Convert to USD first, then to target currency
    final inUSD = fromValue / fromRate;
    final convertedValue = inUSD * toRate;
    
    _toController.text = convertedValue.toStringAsFixed(2);
    
    // Save to history
    LocalStorageService.addToHistory({
      'from': _fromCurrency,
      'to': _toCurrency,
      'fromValue': fromValue,
      'toValue': convertedValue,
      'timestamp': DateTime.now().toIso8601String(),
      'type': ConversionType.currency.toString(),
    });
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
        title: const Text('Convertidor de Monedas'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar tasas',
            onPressed: () {
              // Future: Fetch latest rates
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Modo offline - usando tasas pre-cargadas')),
              );
            },
          ),
        ],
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
                              hintText: 'Ingresa valor',
                            ),
                            onChanged: (_) => _convert(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 120,
                          child: DropdownButton<String>(
                            value: _fromCurrency,
                            isExpanded: true,
                            items: _currencies.keys.map((code) {
                              final currency = _currencies[code]!;
                              return DropdownMenuItem(
                                value: code,
                                child: Text('$code - ${currency.name}'),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _fromCurrency = value!;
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
                  final temp = _fromCurrency;
                  _fromCurrency = _toCurrency;
                  _toCurrency = temp;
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
                          width: 120,
                          child: DropdownButton<String>(
                            value: _toCurrency,
                            isExpanded: true,
                            items: _currencies.keys.map((code) {
                              final currency = _currencies[code]!;
                              return DropdownMenuItem(
                                value: code,
                                child: Text('$code - ${currency.name}'),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _toCurrency = value!;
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
            
            const SizedBox(height: 24),
            
            // Rate info
            Card(
              color: Theme.of(context).colorScheme.surfaceVariant,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Tasa: 1 $_fromCurrency = ${(_currencies[_toCurrency]!.rate / _currencies[_fromCurrency]!.rate).toStringAsFixed(4)} $_toCurrency',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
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
import 'package:multi_converter_pwa/services/local_storage_service.dart';
import 'package:multi_converter_pwa/models/converter_models.dart';

class CurrencyConverterScreen extends StatefulWidget {
  const CurrencyConverterScreen({super.key});

  @override
  State<CurrencyConverterScreen> createState() => _CurrencyConverterScreenState();
}

class _CurrencyConverterScreenState extends State<CurrencyConverterScreen> {
  final TextEditingController _fromController = TextEditingController();
  final TextEditingController _toController = TextEditingController();
  
  String _fromCurrency = 'USD';
  String _toCurrency = 'EUR';
  
  final Map<String, CurrencyRate> _currencies = {
    'USD': CurrencyRate(code: 'USD', name: 'Dólar Americano', rate: 1.0),
    'EUR': CurrencyRate(code: 'EUR', name: 'Euro', rate: 0.92),
    'GBP': CurrencyRate(code: 'GBP', name: 'Libra Esterlina', rate: 0.79),
    'JPY': CurrencyRate(code: 'JPY', name: 'Yen Japonés', rate: 149.5),
    'CNY': CurrencyRate(code: 'CNY', name: 'Yuan Chino', rate: 7.18),
    'MXN': CurrencyRate(code: 'MXN', name: 'Peso Mexicano', rate: 17.2),
    'BRL': CurrencyRate(code: 'BRL', name: 'Real Brasileño', rate: 4.95),
    'ARS': CurrencyRate(code: 'ARS', name: 'Peso Argentino', rate: 349.5),
    'COP': CurrencyRate(code: 'COP', name: 'Peso Colombiano', rate: 3950.0),
    'CLP': CurrencyRate(code: 'CLP', name: 'Peso Chileno', rate: 920.0),
  };

  @override
  void initState() {
    super.initState();
    _loadOfflineRates();
  }

  Future<void> _loadOfflineRates() async {
    final data = LocalStorageService.getCurrencyData();
    if (data != null) {
      // Update rates from storage
      setState(() {
        // Rates would be loaded here
      });
    }
  }

  void _convert() {
    if (_fromController.text.isEmpty) return;
    
    final fromValue = double.tryParse(_fromController.text) ?? 0.0;
    final fromRate = _currencies[_fromCurrency]?.rate ?? 1.0;
    final toRate = _currencies[_toCurrency]?.rate ?? 1.0;
    
    // Convert to USD first, then to target currency
    final inUSD = fromValue / fromRate;
    final convertedValue = inUSD * toRate;
    
    _toController.text = convertedValue.toStringAsFixed(2);
    
    // Save to history
    LocalStorageService.addToHistory({
      'from': _fromCurrency,
      'to': _toCurrency,
      'fromValue': fromValue,
      'toValue': convertedValue,
      'timestamp': DateTime.now().toIso8601String(),
      'type': ConversionType.currency.toString(),
    });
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
        title: const Text('Convertidor de Monedas'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar tasas',
            onPressed: () {
              // Future: Fetch latest rates
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Modo offline - usando tasas pre-cargadas')),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Info banner
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline, color: Colors.blue),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Modo offline activo - Tasas de cambio pre-cargadas',
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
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
                          width: 120,
                          child: DropdownButton<String>(
                            value: _fromCurrency,
                            isExpanded: true,
                            items: _currencies.keys.map((code) {
                              final currency = _currencies[code]!;
                              return DropdownMenuItem(
                                value: code,
                                child: Text('$code - ${currency.name}'),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _fromCurrency = value!;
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
                  final temp = _fromCurrency;
                  _fromCurrency = _toCurrency;
                  _toCurrency = temp;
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
                          width: 120,
                          child: DropdownButton<String>(
                            value: _toCurrency,
                            isExpanded: true,
                            items: _currencies.keys.map((code) {
                              final currency = _currencies[code]!;
                              return DropdownMenuItem(
                                value: code,
                                child: Text('$code - ${currency.name}'),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _toCurrency = value!;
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
            
            const SizedBox(height: 24),
            
            // Rate info
            Card(
              color: Colors.grey.shade100,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  'Tasa: 1 $_fromCurrency = ${(_currencies[_toCurrency]!.rate / _currencies[_fromCurrency]!.rate).toStringAsFixed(4)} $_toCurrency',
                  style: const TextStyle(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


