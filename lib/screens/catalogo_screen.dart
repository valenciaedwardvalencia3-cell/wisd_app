// ================= CATÁLOGO WISD + FIREBASE =================
// 🔥 Muestra productos y permite agregarlos al carrito real
// Guarda en:
// usuarios/{uid}/carrito/{producto}

// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Colores personalizados
import '../utils/colors.dart';



// ================= PANTALLA CATÁLOGO =================
class CatalogoScreen extends StatelessWidget {
  const CatalogoScreen({super.key});



  // ================= FUNCIÓN AGREGAR AL CARRITO =================
  Future<void> agregarAlCarrito({
    required BuildContext context,
    required String nombre,
    required String imagen,
    required int precio,
  }) async {

    // Usuario actual
    final usuario = FirebaseAuth.instance.currentUser;

    // Validar sesión
    if (usuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Debes iniciar sesión"),
        ),
      );
      return;
    }

    try {

      // Referencia al producto dentro del carrito
      final productoRef = FirebaseFirestore.instance
          .collection("usuarios")
          .doc(usuario.uid)
          .collection("carrito")
          .doc(nombre);



      // Verificar si ya existe
      final doc = await productoRef.get();



      // Si ya existe, aumentar cantidad
      if (doc.exists) {

        final cantidadActual =
            (doc.data() as Map<String, dynamic>)["cantidad"] ?? 1;

        await productoRef.update({
          "cantidad": cantidadActual + 1,
        });

      } else {

        // Si no existe, crear producto
        await productoRef.set({
          "nombre": nombre,
          "imagen": imagen,
          "precio": precio,
          "cantidad": 1,
        });
      }



      // Mensaje éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("$nombre agregado al carrito"),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );
    }
  }



  // ================= INTERFAZ PRINCIPAL =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: WISDColors.fondo,


      // ================= BARRA SUPERIOR =================
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Catálogo WISD',
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),



      // ================= LISTA PRODUCTOS =================
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              // ================= PRODUCTO 1 =================
              productoCard(
                context,
                'assets/images/producto1.png',
                'Camiseta Urbana WISD',
                85000,
              ),

              const SizedBox(height: 25),



              // ================= PRODUCTO 2 =================
              productoCard(
                context,
                'assets/images/producto2.png',
                'Chaqueta Street WISD',
                150000,
              ),

              const SizedBox(height: 25),



              // ================= PRODUCTO 3 =================
              productoCard(
                context,
                'assets/images/producto3.png',
                'Gorra Premium WISD',
                65000,
              ),
            ],
          ),
        ),
      ),
    );
  }



  // ================= TARJETA REUTILIZABLE =================
  Widget productoCard(
    BuildContext context,
    String imagen,
    String nombre,
    int precio,
  ) {

    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(25),

        boxShadow: const [
          BoxShadow(
            color: Colors.black54,
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),



      child: Padding(
        padding: const EdgeInsets.all(15),

        child: Column(
          children: [

            // ================= IMAGEN =================
            ClipRRect(
              borderRadius: BorderRadius.circular(20),

              child: Image.asset(
                imagen,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 15),



            // ================= NOMBRE =================
            Text(
              nombre,
              textAlign: TextAlign.center,

              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),



            // ================= PRECIO =================
            Text(
              "\$$precio COP",
              style: const TextStyle(
                color: WISDColors.principal,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),



            // ================= TEXTO =================
            const Text(
              'Moda exclusiva WISD',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),



            // ================= BOTÓN AGREGAR =================
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {
                  agregarAlCarrito(
                    context: context,
                    nombre: nombre,
                    imagen: imagen,
                    precio: precio,
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: WISDColors.principal,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: const Text(
                  "Agregar al carrito",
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