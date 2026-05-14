// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Colores personalizados
import '../utils/colors.dart';

// Pantalla login
import 'login_screen.dart';



// ================= PANTALLA REGISTRO =================
class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}



class _RegistroScreenState extends State<RegistroScreen> {

  // ================= CONTROLADORES =================

  // Nombre completo
  final TextEditingController nombreController = TextEditingController();

  // Correo
  final TextEditingController correoController = TextEditingController();

  // Teléfono
  final TextEditingController telefonoController = TextEditingController();

  // Ciudad
  final TextEditingController ciudadController = TextEditingController();

  // Contraseña
  final TextEditingController passwordController = TextEditingController();

  // Estado de carga
  bool cargando = false;



  // ================= FUNCIÓN REGISTRO =================
  Future<void> registrarUsuario() async {

    // Validar campos vacíos
    if (nombreController.text.trim().isEmpty ||
        correoController.text.trim().isEmpty ||
        telefonoController.text.trim().isEmpty ||
        ciudadController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Completa todos los campos"),
        ),
      );

      return;
    }



    // Activar loading
    setState(() {
      cargando = true;
    });

    try {

      // ================= CREAR USUARIO EN FIREBASE AUTH =================
      UserCredential usuarioCreado =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: correoController.text.trim(),
        password: passwordController.text.trim(),
      );



      // ================= GUARDAR DATOS EN FIRESTORE =================
      await FirebaseFirestore.instance
          .collection("usuarios")
          .doc(usuarioCreado.user!.uid)
          .set({

        // Nombre
        "nombre": nombreController.text.trim(),

        // Correo
        "correo": correoController.text.trim(),

        // Teléfono
        "telefono": telefonoController.text.trim(),

        // Ciudad
        "ciudad": ciudadController.text.trim(),

        // Fecha registro
        "fechaRegistro": DateTime.now(),
      });



      // ================= MENSAJE ÉXITO =================
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Usuario registrado correctamente"),
        ),
      );



      // ================= IR A LOGIN =================
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginScreen(),
        ),
      );

    } on FirebaseAuthException catch (e) {

      String mensaje = "Error al registrarse";

      // Correo ya existe
      if (e.code == 'email-already-in-use') {
        mensaje = "Ese correo ya está registrado";
      }

      // Contraseña débil
      else if (e.code == 'weak-password') {
        mensaje = "La contraseña debe tener mínimo 6 caracteres";
      }

      // Correo inválido
      else if (e.code == 'invalid-email') {
        mensaje = "Correo inválido";
      }



      // Mostrar error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(mensaje),
        ),
      );

    } finally {

      // Desactivar loading
      setState(() {
        cargando = false;
      });
    }
  }



  // ================= INTERFAZ =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: WISDColors.fondo,

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Registro WISD"),
      ),



      // ================= FORMULARIO =================
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const SizedBox(height: 30),



            // ================= NOMBRE =================
            TextField(
              controller: nombreController,
              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Nombre completo",
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= CORREO =================
            TextField(
              controller: correoController,
              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Correo electrónico",
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= TELÉFONO =================
            TextField(
              controller: telefonoController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Teléfono",
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= CIUDAD =================
            TextField(
              controller: ciudadController,
              style: const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Ciudad",
                labelStyle: TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= CONTRASEÑA =================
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



            // ================= BOTÓN REGISTRAR =================
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: cargando ? null : registrarUsuario,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),

                child: cargando
                    ? const CircularProgressIndicator()
                    : const Text(
                        "Registrarse",
                        style: TextStyle(fontSize: 18),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}