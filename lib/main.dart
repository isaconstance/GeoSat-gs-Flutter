import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/intro_screen.dart';


void main() {
  runApp(const GeoSatApp());
}

class GeoSatApp extends StatelessWidget{
  const GeoSatApp({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GeoSat',
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      //home: const SplashScreen(),
      home: IntroScreen(),
    );
  }
}
