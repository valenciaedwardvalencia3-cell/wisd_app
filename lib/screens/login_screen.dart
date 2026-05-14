// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Authentication
import 'package:firebase_auth/firebase_auth.dart';

// Colores personalizados de WISD
import '../utils/colors.dart';

// Pantalla menú principal
import 'menu_screen.dart';


// ================= PANTALLA LOGIN =================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}



// ================= ESTADO LOGIN =================
class _LoginScreenState extends State<LoginScreen> {

  // ================= CONTROLADORES =================

  // Controlador para capturar correo
  final TextEditingController correoController = TextEditingController();

  // Controlador para capturar contraseña
  final TextEditingController passwordController = TextEditingController();

  // Variable para mostrar carga mientras Firebase responde
  bool cargando = false;



  // ================= FUNCIÓN INICIAR SESIÓN =================
  Future<void> iniciarSesion() async {

    // Activamos estado de carga
    setState(() {
      cargando = true;
    });

    try {

      // ================= LOGIN CON FIREBASE =================
      await FirebaseAuth.instance.signInWithEmailAndPassword(

        // Eliminamos espacios
        email: correoController.text.trim(),

        // Contraseña
        password: passwordController.text.trim(),
      );


      // ================= MENSAJE DE ÉXITO =================
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Inicio de sesión exitoso"),
        ),
      );


      // ================= IR AL MENÚ PRINCIPAL =================
      // Borra todas las pantallas anteriores para evitar volver a Inicio
      Navigator.pushAndRemoveUntil(

        context,

        MaterialPageRoute(
          builder: (context) => const MenuScreen(),
        ),

        // Elimina historial de navegación
        (route) => false,
      );

    }


    // ================= MANEJO DE ERRORES =================
    on FirebaseAuthException catch (e) {

      String mensaje = "Error al iniciar sesión";


      // Usuario no existe
      if (e.code == 'user-not-found') {
        mensaje = "Usuario no encontrado";
      }

      // Contraseña incorrecta
      else if (e.code == 'wrong-password') {
        mensaje = "Contraseña incorrecta";
      }

      // Correo inválido
      else if (e.code == 'invalid-email') {
        mensaje = "Correo inválido";
      }

      // Credenciales incorrectas
      else if (e.code == 'invalid-credential') {
        mensaje = "Datos incorrectos";
      }


      // Mostrar mensaje de error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
        ),
      );
    }


    // ================= FINALIZAR CARGA =================
    finally {

      setState(() {
        cargando = false;
      });
    }
  }



  // ================= LIBERAR MEMORIA =================
  @override
  void dispose() {

    correoController.dispose();
    passwordController.dispose();

    super.dispose();
  }



  // ================= INTERFAZ VISUAL =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // Fondo principal WISD
      backgroundColor: WISDColors.fondo,


      // ================= BARRA SUPERIOR =================
      appBar: AppBar(

        backgroundColor: Colors.black,

        title: const Text("Login WISD"),
      ),


      // ================= CUERPO =================
      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            // ================= TÍTULO =================
            const Text(
              "Bienvenido de nuevo",
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),



            // ================= CAMPO CORREO =================
            TextField(

              controller: correoController,

              keyboardType: TextInputType.emailAddress,

              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(

                labelText: "Correo electrónico",

                labelStyle: TextStyle(color: Colors.white70),

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= CAMPO CONTRASEÑA =================
            TextField(

              controller: passwordController,

              obscureText: true,

              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(

                labelText: "Contraseña",

                labelStyle: TextStyle(color: Colors.white70),

                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),



            // ================= BOTÓN INGRESAR =================
            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                // Si está cargando, se bloquea
                onPressed: cargando ? null : iniciarSesion,

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.white,

                  foregroundColor: Colors.black,

                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),

                // Mostrar loading o texto
                child: cargando

                    ? const CircularProgressIndicator()

                    : const Text(
                        "Ingresar",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}