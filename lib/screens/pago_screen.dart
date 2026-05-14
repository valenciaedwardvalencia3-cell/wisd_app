// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Colores
import '../utils/colors.dart';



// ================= PANTALLA DE PAGO =================
class PagoScreen extends StatefulWidget {

  // Total recibido desde carrito
  final int total;

  const PagoScreen({
    super.key,
    required this.total,
  });

  @override
  State<PagoScreen> createState() => _PagoScreenState();
}



class _PagoScreenState extends State<PagoScreen> {

  // ================= CONTROLADORES =================
  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController tarjetaController =
      TextEditingController();

  final TextEditingController direccionController =
      TextEditingController();

  final TextEditingController ciudadController =
      TextEditingController();

  bool cargando = false;



  // ================= FORMATO PRECIO =================
  String formatoPrecio(int valor) {
    return valor.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }



  // ================= FINALIZAR COMPRA =================
  Future<void> finalizarCompra() async {

    // Validar campos
    if (nombreController.text.isEmpty ||
        tarjetaController.text.isEmpty ||
        direccionController.text.isEmpty ||
        ciudadController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Completa todos los campos"),
        ),
      );

      return;
    }



    setState(() {
      cargando = true;
    });

    try {

      final usuario =
          FirebaseAuth.instance.currentUser;

      if (usuario == null) return;



      // ================= GUARDAR PEDIDO =================
      await FirebaseFirestore.instance
          .collection("usuarios")
          .doc(usuario.uid)
          .collection("pedidos")
          .add({

        "nombreTitular":
            nombreController.text.trim(),

        "direccion":
            direccionController.text.trim(),

        "ciudad":
            ciudadController.text.trim(),

        "total": widget.total,

        "fecha":
            DateTime.now(),
      });



      // ================= VACIAR CARRITO =================
      final carrito = await FirebaseFirestore
          .instance
          .collection("usuarios")
          .doc(usuario.uid)
          .collection("carrito")
          .get();

      for (var doc in carrito.docs) {
        await doc.reference.delete();
      }



      // ================= MENSAJE ÉXITO =================
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text("Compra realizada con éxito"),
        ),
      );



      // Regresar
      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error: $e"),
        ),
      );

    } finally {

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
        title: const Text("Pago WISD"),
      ),



      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // ================= TOTAL =================
            Text(
              "Total a pagar: \$${formatoPrecio(widget.total)}",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),



            // ================= NOMBRE =================
            TextField(
              controller: nombreController,
              style:
                  const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Nombre del titular",
                labelStyle:
                    TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= TARJETA =================
            TextField(
              controller: tarjetaController,
              keyboardType:
                  TextInputType.number,
              style:
                  const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Número de tarjeta",
                labelStyle:
                    TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= DIRECCIÓN =================
            TextField(
              controller: direccionController,
              style:
                  const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Dirección",
                labelStyle:
                    TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),



            // ================= CIUDAD =================
            TextField(
              controller: ciudadController,
              style:
                  const TextStyle(color: Colors.white),

              decoration: const InputDecoration(
                labelText: "Ciudad",
                labelStyle:
                    TextStyle(color: Colors.white70),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),



            // ================= BOTÓN PAGAR =================
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed:
                    cargando ? null : finalizarCompra,

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      WISDColors.principal,
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                ),

                child: cargando
                    ? const CircularProgressIndicator()
                    : const Text(
                        "Finalizar compra",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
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