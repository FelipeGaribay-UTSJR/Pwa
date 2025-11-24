import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class FormatConverterScreen extends StatefulWidget {
  const FormatConverterScreen({super.key});

  @override
  State<FormatConverterScreen> createState() => _FormatConverterScreenState();
}

class _FormatConverterScreenState extends State<FormatConverterScreen> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();
  
  String _fromFormat = 'Texto';
  String _toFormat = 'Base64';

  final List<String> _formats = ['Texto', 'Base64', 'URI', 'Binario'];

  void _convert() {
    if (_inputController.text.isEmpty) {
      _outputController.clear();
      return;
    }
    
    String convertedValue = '';
    
    try {
      if (_fromFormat == 'Texto' && _toFormat == 'Base64') {
        convertedValue = _encodeBase64(_inputController.text);
      } else if (_fromFormat == 'Base64' && _toFormat == 'Texto') {
        convertedValue = _decodeBase64(_inputController.text);
      } else if (_fromFormat == 'Texto' && _toFormat == 'URI') {
        convertedValue = Uri.encodeComponent(_inputController.text);
      } else if (_fromFormat == 'URI' && _toFormat == 'Texto') {
        convertedValue = Uri.decodeComponent(_inputController.text);
      } else if (_fromFormat == 'Texto' && _toFormat == 'Binario') {
        convertedValue = _textToBinary(_inputController.text);
      } else if (_fromFormat == 'Binario' && _toFormat == 'Texto') {
        convertedValue = _binaryToText(_inputController.text);
      } else {
        convertedValue = _inputController.text;
      }
    } catch (e) {
      convertedValue = 'Error: $e';
    }
    
    _outputController.text = convertedValue;
  }

  String _encodeBase64(String text) {
    final bytes = utf8.encode(text);
    return base64Encode(bytes);
  }

  String _decodeBase64(String base64) {
    try {
      final bytes = base64Decode(base64);
      return utf8.decode(bytes);
    } catch (e) {
      return 'Error al decodificar';
    }
  }

  String _textToBinary(String text) {
    return text.codeUnits
        .map((char) => char.toRadixString(2).padLeft(8, '0'))
        .join(' ');
  }

  String _binaryToText(String binary) {
    try {
      final bytes = binary
          .split(' ')
          .map((byte) => int.parse(byte, radix: 2))
          .toList();
      return String.fromCharCodes(bytes);
    } catch (e) {
      return 'Error al decodificar binario';
    }
  }

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Convertidor de Formatos'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Format selection
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text('Desde', style: TextStyle(fontSize: 14)),
                          const SizedBox(height: 8),
                          DropdownButton<String>(
                            value: _fromFormat,
                            isExpanded: true,
                            items: _formats.map((format) {
                              return DropdownMenuItem(
                                value: format,
                                child: Text(format),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _fromFormat = value!;
                              });
                              _convert();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Text('A', style: TextStyle(fontSize: 14)),
                          const SizedBox(height: 8),
                          DropdownButton<String>(
                            value: _toFormat,
                            isExpanded: true,
                            items: _formats.map((format) {
                              return DropdownMenuItem(
                                value: format,
                                child: Text(format),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                _toFormat = value!;
                              });
                              _convert();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 24),
            
            // Input
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Entrada ($_fromFormat)',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _inputController,
                      maxLines: 8,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'Ingresa el texto a convertir',
                      ),
                      onChanged: (_) => _convert(),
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
                  final temp = _fromFormat;
                  _fromFormat = _toFormat;
                  _toFormat = temp;
                });
                final tempController = _inputController.text;
                _inputController.text = _outputController.text;
                _outputController.text = tempController;
              },
            ),
            
            // Output
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Salida ($_toFormat)',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _outputController,
                            maxLines: 8,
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
                            if (_outputController.text.isNotEmpty) {
                              Clipboard.setData(ClipboardData(text: _outputController.text));
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Copiado al portapapeles'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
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

