import 'package:flutter/material.dart';
import '../utils/colors.dart';

class BotonWISD extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;

  const BotonWISD({
    super.key,
    required this.texto,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: WISDColors.boton,
        foregroundColor: WISDColors.textoBoton,
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}