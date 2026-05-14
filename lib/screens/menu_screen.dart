// ================= IMPORTAMOS LIBRERÍAS =================

// Flutter principal
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Pantallas
import 'inicio_screen.dart';
import 'catalogo_screen.dart';
import 'carrito_screen.dart';
import 'perfil_screen.dart';



// ================= MENÚ PRINCIPAL =================
class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}



// ================= ESTADO DEL MENÚ =================
class _MenuScreenState extends State<MenuScreen> {

  // ================= CONTROL DE PÁGINAS =================
  // 0 = Inicio
  // 1 = Catálogo
  // 2 = Carrito
  // 3 = Perfil
  int paginaActual = 0;



  // ================= LISTA DE PANTALLAS =================
  final List<Widget> paginas = [

    // Pantalla Inicio
    const InicioScreen(),

    // Pantalla Catálogo
    const CatalogoScreen(),

    // Pantalla Carrito
    const CarritoScreen(),

    // Pantalla Perfil
    const PerfilScreen(),
  ];



  // ================= FUNCIÓN CERRAR SESIÓN =================
  Future<void> cerrarSesion() async {

    try {

      // Cierra sesión en Firebase
      await FirebaseAuth.instance.signOut();

      // Mensaje de éxito
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Sesión cerrada correctamente"),
        ),
      );



      // Regresa al inicio y elimina historial
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const InicioScreen(),
        ),
        (route) => false,
      );

    } catch (e) {

      // Error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error al cerrar sesión: $e"),
        ),
      );
    }
  }



  // ================= INTERFAZ =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          "WISD Original Wear",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),



        // ================= BOTÓN CERRAR SESIÓN =================
        actions: [

          IconButton(
            icon: const Icon(
              Icons.logout,
              color: Colors.white,
            ),

            onPressed: () {

              // Confirmación antes de salir
              showDialog(
                context: context,

                builder: (context) => AlertDialog(

                  backgroundColor: Colors.black,

                  title: const Text(
                    "Cerrar sesión",
                    style: TextStyle(color: Colors.white),
                  ),

                  content: const Text(
                    "¿Seguro que deseas cerrar sesión?",
                    style: TextStyle(color: Colors.white70),
                  ),

                  actions: [

                    // Cancelar
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },

                      child: const Text(
                        "Cancelar",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),



                    // Confirmar
                    TextButton(
                      onPressed: () {

                        Navigator.pop(context);

                        cerrarSesion();
                      },

                      child: const Text(
                        "Salir",
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),



      // ================= CONTENIDO =================
      body: paginas[paginaActual],



      // ================= MENÚ INFERIOR =================
      bottomNavigationBar: BottomNavigationBar(

        // Página seleccionada
        currentIndex: paginaActual,



        // Cambiar página
        onTap: (index) {

          setState(() {
            paginaActual = index;
          });
        },



        // ================= ESTILO =================
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,



        // ================= OPCIONES =================
        items: const [

          // INICIO
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Inicio',
          ),

          // CATÁLOGO
          BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Catálogo',
          ),

          // CARRITO
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Carrito',
          ),

          // PERFIL
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
      ),
    );
  }
}