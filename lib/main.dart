import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:multi_converter_pwa/screens/home_screen.dart';
import 'package:multi_converter_pwa/services/firebase_service.dart';
import 'package:multi_converter_pwa/services/local_storage_service.dart';
import 'package:multi_converter_pwa/services/theme_service.dart';
import 'package:multi_converter_pwa/providers/theme_provider.dart';

import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Date Formatting
  await initializeDateFormatting('es', null);
  
  // Initialize Firebase
  try {
    await FirebaseService.initializeFirebase();
  } catch (e) {
    debugPrint('Error initializing Firebase: $e');
  }
  
  // Initialize Local Storage
  await LocalStorageService.init();
  
  // Initialize Theme Service
  await ThemeService.init();
  
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);
    
    return MaterialApp(
      title: 'Conversor Multiherramienta',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        cardTheme: CardTheme(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      themeMode: themeMode,
      home: const HomeScreen(),
    );
  }
}


