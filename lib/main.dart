import 'package:flutter/material.dart';

// Firebase
import 'package:firebase_core/firebase_core.dart';

// Splash Screen
import 'screens/splash_screen.dart';


// Función principal
Future<void> main() async {

  // Necesario para inicializar Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa Firebase
  await Firebase.initializeApp();

  // Ejecuta app
  runApp(const WISDApp());
}


// Aplicación principal
class WISDApp extends StatelessWidget {
  const WISDApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      // Quita banner debug
      debugShowCheckedModeBanner: false,

      title: 'WISD Original Wear',

      // Primera pantalla
      home: const SplashScreen(),
    );
  }
}