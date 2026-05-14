import 'dart:async';
import 'package:flutter/material.dart';

// Importamos colores
import '../utils/colors.dart';

// Importamos pantalla de inicio
import 'menu_screen.dart';

// Pantalla de carga inicial
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();

    // Espera 3 segundos y luego pasa a Inicio
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const MenuScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WISDColors.fondo,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Logo
            Image.asset(
              'assets/images/logo.png',
              width: 220,
            ),

            const SizedBox(height: 30),

            // Nombre
            const Text(
              'WISD Original Wear',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Frase
            const Text(
              'Moda urbana auténtica',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 40),

            // Cargando
            const CircularProgressIndicator(
              color: WISDColors.principal,
            ),
          ],
        ),
      ),
    );
  }
}