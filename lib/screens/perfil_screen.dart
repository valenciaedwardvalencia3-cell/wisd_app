// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Colores
import '../utils/colors.dart';

// Pantalla inicio
import 'inicio_screen.dart';



// ================= PANTALLA PERFIL =================
class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});



  // ================= FUNCIÓN CERRAR SESIÓN =================
  Future<void> cerrarSesion(BuildContext context) async {

    // Cerrar sesión Firebase
    await FirebaseAuth.instance.signOut();



    // Ir a inicio
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const InicioScreen(),
      ),
      (route) => false,
    );
  }



  @override
  Widget build(BuildContext context) {

    // Usuario actual
    final usuario = FirebaseAuth.instance.currentUser;



    return Scaffold(

      backgroundColor: WISDColors.fondo,



      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,

        title: const Text(
          'Perfil WISD',
          style: TextStyle(color: Colors.white),
        ),
      ),



      // ================= OBTENER DATOS FIRESTORE =================
      body: FutureBuilder<DocumentSnapshot>(

        future: FirebaseFirestore.instance
            .collection("usuarios")
            .doc(usuario!.uid)
            .get(),

        builder: (context, snapshot) {

          // ================= CARGANDO =================
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            );
          }



          // ================= ERROR =================
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text(
                "No se encontraron datos del usuario",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
              ),
            );
          }



          // ================= DATOS =================
          final datos =
              snapshot.data!.data() as Map<String, dynamic>;

          final nombre = datos["nombre"] ?? "Sin nombre";
          final correo = datos["correo"] ?? "Sin correo";
          final telefono = datos["telefono"] ?? "Sin teléfono";
          final ciudad = datos["ciudad"] ?? "Sin ciudad";



          // ================= CONTENIDO =================
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(25),

              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,

                  children: [

                    // ================= LOGO =================
                    Image.asset(
                      'assets/images/logo.png',
                      width: 120,
                    ),

                    const SizedBox(height: 25),



                    // ================= NOMBRE =================
                    Text(
                      nombre,
                      textAlign: TextAlign.center,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),



                    // ================= CORREO =================
                    Card(
                      color: Colors.grey[900],

                      child: ListTile(
                        leading: const Icon(
                          Icons.email,
                          color: Colors.white,
                        ),

                        title: Text(
                          correo,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),



                    // ================= TELÉFONO =================
                    Card(
                      color: Colors.grey[900],

                      child: ListTile(
                        leading: const Icon(
                          Icons.phone,
                          color: Colors.white,
                        ),

                        title: Text(
                          telefono,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),



                    // ================= CIUDAD =================
                    Card(
                      color: Colors.grey[900],

                      child: ListTile(
                        leading: const Icon(
                          Icons.location_city,
                          color: Colors.white,
                        ),

                        title: Text(
                          ciudad,
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),



                    // ================= BOTÓN CERRAR SESIÓN =================
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed: () {
                          cerrarSesion(context);
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                          padding:
                              const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                        ),

                        child: const Text(
                          'Cerrar sesión',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}