import 'package:flutter/material.dart';

import '../../../domain/models/usuario.dart';

class MisMemesPantalla extends StatelessWidget {
  const MisMemesPantalla({
    super.key,
    required this.usuario,
    required this.onSalir,
  });

  final Usuario usuario;
  final VoidCallback onSalir;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text('Memes de @${usuario.apodo}'),
      actions: [
        IconButton(
          tooltip: 'Cerrar sesión',
          icon: const Icon(Icons.logout),
          onPressed: onSalir,
        ),
      ],
    ),
    body: Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Text(
          '¡Hola, ${usuario.nombre}! Aquí guardarás los memes que crees.',
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}
