import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:siguler/core/config/router.dart';
import 'package:siguler/core/theme/app_theme.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  // Gunakan print untuk debugging yang lebih awal terlihat di logcat
  debugPrint('--- APP STARTING ---');
  
  try {
    WidgetsFlutterBinding.ensureInitialized();
    debugPrint('1. Widgets Binding Initialized');
    
    await dotenv.load(fileName: ".env");
    debugPrint('2. .env Loaded');

    await Firebase.initializeApp();
    debugPrint('3. Firebase Initialized');
    
    await Supabase.initialize(
      url: dotenv.get('SUPABASE_URL'),
      anonKey: dotenv.get('SUPABASE_ANON_KEY'),
    );
    debugPrint('4. Supabase Initialized');

    runApp(
      const ProviderScope(
        child: MyApp(),
      ),
    );
    debugPrint('5. runApp executed');
  } catch (e, stack) {
    debugPrint('CRITICAL INIT ERROR: $e');
    debugPrint('STACKTRACE: $stack');
    
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: Text('Error Inisialisasi:\n$e'),
            ),
          ),
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'SiGuler',
      theme: AppTheme.lightTheme,
      routerConfig: goRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
