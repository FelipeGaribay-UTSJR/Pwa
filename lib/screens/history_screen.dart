import 'package:flutter/material.dart';
import 'package:multi_converter_pwa/services/local_storage_service.dart';
import 'package:multi_converter_pwa/models/converter_models.dart';
import 'package:intl/intl.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<ConversionHistory> _history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  void _loadHistory() {
    try {
      final historyData = LocalStorageService.getConversionHistory();
      setState(() {
        _history = historyData
            .map((json) {
              try {
                return ConversionHistory.fromJson(json);
              } catch (e) {
                debugPrint('Error parsing history item: $e');
                return null;
              }
            })
            .whereType<ConversionHistory>()
            .toList();
      });
    } catch (e) {
      debugPrint('Error loading history: $e');
      setState(() {
        _history = [];
      });
    }
  }

  Future<void> _clearHistory() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar Historial'),
        content: const Text('¿Estás seguro de que quieres borrar todo el historial?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Limpiar'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await LocalStorageService.saveConversionHistory([]);
      setState(() {
        _history = [];
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Historial limpiado')),
        );
      }
    }
  }

  IconData _getIconForType(ConversionType type) {
    switch (type) {
      case ConversionType.currency:
        return Icons.attach_money;
      case ConversionType.units:
        return Icons.scale;
      case ConversionType.temperature:
        return Icons.thermostat;
      case ConversionType.format:
        return Icons.code;
    }
  }

  Color _getColorForType(ConversionType type) {
    switch (type) {
      case ConversionType.currency:
        return Colors.green;
      case ConversionType.units:
        return Colors.blue;
      case ConversionType.temperature:
        return Colors.red;
      case ConversionType.format:
        return Colors.orange;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 1) {
      return 'Ahora';
    } else if (difference.inHours < 1) {
      return 'Hace ${difference.inMinutes} min';
    } else if (difference.inDays < 1) {
      return 'Hace ${difference.inHours} h';
    } else if (difference.inDays == 1) {
      return 'Ayer';
    } else if (difference.inDays < 7) {
      return 'Hace ${difference.inDays} días';
    } else {
      return DateFormat('dd/MM/yyyy').format(date);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _history.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary.withOpacity(0.5),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay conversiones en el historial',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Realiza algunas conversiones para verlas aquí',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
                        ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Historial de Conversiones',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: _clearHistory,
                        tooltip: 'Limpiar historial',
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: _history.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      final item = _history[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: _getColorForType(item.type).withOpacity(0.2),
                            child: Icon(
                              _getIconForType(item.type),
                              color: _getColorForType(item.type),
                            ),
                          ),
                          title: Text(
                            '${item.fromValue.toStringAsFixed(2)} ${item.from} → ${item.toValue.toStringAsFixed(2)} ${item.to}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                          subtitle: Text(_formatDate(item.timestamp)),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}
