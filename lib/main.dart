// Point d'entree de l'application Transport Dakar
// Mariama Ndiaye - DAR26-ESMT

import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/home_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/form_screen.dart';
import 'screens/about_screen.dart';
import 'app_theme.dart';

void main() {
  runApp(const TransportDakarApp());
}

class TransportDakarApp extends StatelessWidget {
  const TransportDakarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Transport Dakar',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.theme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/detail': (context) => const DetailScreen(),
        '/form': (context) => const FormScreen(),
        '/about': (context) => const AboutScreen(),
      },
    );
  }
}