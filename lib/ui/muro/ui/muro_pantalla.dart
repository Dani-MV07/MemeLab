import 'package:flutter/material.dart';

class MuroPantalla extends StatelessWidget {
  const MuroPantalla({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Muro de la clase')),
    body: const Center(
      child: Padding(
        padding: EdgeInsets.all(24),
        child: Text(
          'Aquí verás los memes que publique toda la clase.',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
