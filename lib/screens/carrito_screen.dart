// ================= PANTALLA CARRITO WISD + FIREBASE =================
// 🔥 Carrito conectado a Firebase Auth + Firestore
// 🔥 Ahora conectado a PagoScreen

// ================= IMPORTACIONES =================
import 'package:flutter/material.dart';

// Firebase Auth
import 'package:firebase_auth/firebase_auth.dart';

// Firestore
import 'package:cloud_firestore/cloud_firestore.dart';

// Colores personalizados
import '../utils/colors.dart';

// 🔥 IMPORTAR PANTALLA DE PAGO
import 'pago_screen.dart';



// ================= PANTALLA PRINCIPAL =================
class CarritoScreen extends StatefulWidget {
  const CarritoScreen({super.key});

  @override
  State<CarritoScreen> createState() =>
      _CarritoScreenState();
}



class _CarritoScreenState
    extends State<CarritoScreen> {

  // ================= USUARIO ACTUAL =================
  final User? usuario =
      FirebaseAuth.instance.currentUser;



  // ================= REFERENCIA FIRESTORE =================
  CollectionReference get carritoRef {
    return FirebaseFirestore.instance
        .collection("usuarios")
        .doc(usuario!.uid)
        .collection("carrito");
  }



  // ================= ELIMINAR PRODUCTO =================
  Future<void> eliminarProducto(
      String productoId) async {

    await carritoRef.doc(productoId).delete();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text("Producto eliminado del carrito"),
      ),
    );
  }



  // ================= FORMATO PRECIO =================
  String formatoPrecio(int valor) {
    return valor.toString().replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
  }



  // ================= INTERFAZ =================
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: WISDColors.fondo,



      // ================= APPBAR =================
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Carrito WISD"),
        centerTitle: true,
      ),



      // ================= STREAM FIRESTORE =================
      body: StreamBuilder<QuerySnapshot>(

        stream: carritoRef.snapshots(),

        builder: (context, snapshot) {

          // ================= CARGANDO =================
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.white,
              ),
            );
          }



          // ================= CARRITO VACÍO =================
          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "Tu carrito está vacío",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                ),
              ),
            );
          }



          // ================= PRODUCTOS =================
          final productos = snapshot.data!.docs;



          // ================= CALCULAR TOTAL =================
          int total = 0;

          for (var producto in productos) {

            final data =
                producto.data()
                    as Map<String, dynamic>;

            total +=
                ((data["precio"] ?? 0) as int) *
                ((data["cantidad"] ?? 1) as int);
          }



          // ================= CONTENIDO =================
          return Column(
            children: [

              // ================= LISTA =================
              Expanded(
                child: ListView.builder(

                  itemCount: productos.length,

                  itemBuilder:
                      (context, index) {

                    final producto =
                        productos[index];

                    final data =
                        producto.data()
                            as Map<String,
                                dynamic>;

                    final nombre =
                        data["nombre"] ??
                            "Producto";

                    final imagen =
                        data["imagen"] ?? "";

                    final precio =
                        data["precio"] ?? 0;

                    final cantidad =
                        data["cantidad"] ?? 1;

                    final subtotal =
                        precio * cantidad;



                    return Card(

                      color: Colors.grey[900],

                      margin:
                          const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),

                      child: Padding(
                        padding:
                            const EdgeInsets.all(
                                12),

                        child: Row(
                          children: [

                            // ================= IMAGEN =================
                            ClipRRect(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          10),

                              child: Image.asset(
                                imagen,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),

                            const SizedBox(
                                width: 15),



                            // ================= INFORMACIÓN =================
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  // Nombre
                                  Text(
                                    nombre,
                                    style:
                                        const TextStyle(
                                      color: Colors
                                          .white,
                                      fontSize:
                                          16,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                          8),

                                  // Precio
                                  Text(
                                    "Precio: \$${formatoPrecio(precio)}",
                                    style:
                                        const TextStyle(
                                      color:
                                          WISDColors
                                              .secundario,
                                    ),
                                  ),

                                  // Cantidad
                                  Text(
                                    "Cantidad: $cantidad",
                                    style:
                                        const TextStyle(
                                      color: Colors
                                          .white70,
                                    ),
                                  ),

                                  // Subtotal
                                  Text(
                                    "Subtotal: \$${formatoPrecio(subtotal)}",
                                    style:
                                        const TextStyle(
                                      color:
                                          WISDColors
                                              .principal,
                                      fontWeight:
                                          FontWeight
                                              .bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),



                            // ================= ELIMINAR =================
                            IconButton(
                              onPressed: () =>
                                  eliminarProducto(
                                      producto
                                          .id),

                              icon: const Icon(
                                Icons.delete,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),



              // ================= TOTAL Y PAGO =================
              Container(

                padding:
                    const EdgeInsets.all(20),

                decoration:
                    const BoxDecoration(
                  color: Colors.black,
                  border: Border(
                    top: BorderSide(
                      color: Colors.white24,
                    ),
                  ),
                ),

                child: Column(
                  children: [

                    // ================= TOTAL =================
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        const Text(
                          "Total:",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        Text(
                          "\$${formatoPrecio(total)}",
                          style:
                              const TextStyle(
                            color:
                                WISDColors
                                    .principal,
                            fontSize: 22,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),



                    // ================= BOTÓN CONTINUAR =================
                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(

                        // 🔥 ABRIR PAGO SCREEN
                        onPressed: () {

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) =>
                                      PagoScreen(
                                total: total,
                              ),
                            ),
                          );
                        },

                        style:
                            ElevatedButton
                                .styleFrom(
                          backgroundColor:
                              WISDColors
                                  .principal,
                          foregroundColor:
                              Colors.black,
                          padding:
                              const EdgeInsets
                                  .symmetric(
                            vertical: 15,
                          ),
                        ),

                        child: const Text(
                          "Continuar compra",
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
            ],
          );
        },
      ),
    );
  }
}