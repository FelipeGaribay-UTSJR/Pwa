import 'package:flutter/material.dart';
import 'package:multi_converter_pwa/widgets/converter_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const ConvertersGrid(),
    const TrendsScreen(),
    const SettingsScreen(),
  ];

  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.swap_horiz),
      label: 'Convertidores',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.trending_up),
      label: 'Tendencias',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: 'Configuración',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Conversor Multiherramienta',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.swap_horiz),
            label: 'Convertidores',
          ),
          NavigationDestination(
            icon: Icon(Icons.trending_up),
            label: 'Tendencias',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: 'Configuración',
          ),
        ],
      ),
    );
  }
}

class ConvertersGrid extends StatelessWidget {
  const ConvertersGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: _getCrossAxisCount(context),
      padding: const EdgeInsets.all(16),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: const [
        ConverterCard(
          icon: Icons.scale,
          title: 'Unidades',
          color: Colors.blue,
          converterType: ConverterType.units,
        ),
        ConverterCard(
          icon: Icons.attach_money,
          title: 'Monedas',
          color: Colors.green,
          converterType: ConverterType.currency,
        ),
        ConverterCard(
          icon: Icons.code,
          title: 'Formatos',
          color: Colors.orange,
          converterType: ConverterType.format,
        ),
        ConverterCard(
          icon: Icons.thermostat,
          title: 'Temperatura',
          color: Colors.red,
          converterType: ConverterType.temperature,
        ),
      ],
    );
  }

  int _getCrossAxisCount(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width > 900) return 4;
    if (width > 600) return 3;
    return 2;
  }
}

enum ConverterType { units, currency, format, temperature }

class TrendsScreen extends StatelessWidget {
  const TrendsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Gráficas de Tendencias',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dólar vs Euro (Últimos 7 días)',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: Placeholder(
                    fallbackHeight: 200,
                    child: const Center(
                      child: Text(
                          'Gráfico de líneas mostra\nría la tendencia aquí'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Conversiones Populares',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: Placeholder(
                    fallbackHeight: 200,
                    child: const Center(
                      child: Text(
                          'Gráfico de barras con\n conversiones más usadas'),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.cloud_off),
            title: const Text('Modo Offline'),
            subtitle: const Text('Usar sin conexión a internet'),
            trailing: Switch(
              value: false, // This would be from a state provider
              onChanged: (value) {},
            ),
          ),
        ),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info),
            title: Text('Versión'),
            subtitle: Text('1.0.0'),
          ),
        ),
      ],
    );
  }
}
