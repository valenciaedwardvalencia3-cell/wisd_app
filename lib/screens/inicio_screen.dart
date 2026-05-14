import 'package:flutter/material.dart';

// Importamos colores personalizados
import '../utils/colors.dart';

// Importamos botón reutilizable
import '../widgets/boton_wisd.dart';

// Importamos pantallas
import 'login_screen.dart';
import 'registro_screen.dart';
import 'catalogo_screen.dart';

// Pantalla principal de bienvenida
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WISDColors.fondo,

      // SafeArea evita que se monte sobre barra superior del celular
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(30),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  // LOGO
                  Image.asset(
                    'assets/images/logo.png',
                    width: 180,
                  ),

                  const SizedBox(height: 25),

                  // TÍTULO PRINCIPAL
                  const Text(
                    'WISD Original Wear',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // SUBTÍTULO
                  const Text(
                    'Moda urbana auténtica',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: WISDColors.secundario,
                      fontSize: 18,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // BOTÓN INGRESAR
                  BotonWISD(
                    texto: 'Ingresar',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 15),

                  // BOTÓN REGISTRO
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RegistroScreen(),
                        ),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.white),
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Registrarse',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // BOTÓN CATÁLOGO
                  BotonWISD(
                    texto: 'Ver Catálogo',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CatalogoScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}