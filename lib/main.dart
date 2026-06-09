import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/intro_screen.dart';
import 'screens/home_screen.dart';
import 'screens/alerts_screen.dart';
import 'screens/prevention_screen.dart';
import 'screens/emergency_screen.dart';

void main() {
  runApp(const GeoSatApp());
}

class GeoSatApp extends StatelessWidget {
  const GeoSatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeoSat',
      theme: ThemeData(fontFamily: 'Roboto'),
      initialRoute: "/splash",
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/': (context) => const IntroScreen(),
        '/home': (context) => const HomeScreen(),
        '/alertas': (context) => const AlertsScreen(),
        '/dicas': (context) => const PreventionScreen(),
        '/emergencia': (context) => const EmergencyScreen(),
      },
      // home: const SplashScreen(),
      //home: IntroScreen(),
      //home: HomeScreen(),
      //home: AlertsScreen(),
      //home: PreventionScreen(),
      // home: EmergencyScreen(),
    );
  }
}
