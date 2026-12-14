import 'package:flutter/material.dart';

class AjustesPantalla extends StatefulWidget {
  const AjustesPantalla({super.key});

  @override
  State<AjustesPantalla> createState() => _AjustesPantallaState();
}

class _AjustesPantallaState extends State<AjustesPantalla> {
  bool _mayusculas = true;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Ajustes')),
    body: ListView(
      children: [
        SwitchListTile(
          title: const Text('Texto en mayúsculas'),
          subtitle: const Text('Como en los memes clásicos'),
          value: _mayusculas,
          onChanged: (valor) => setState(() => _mayusculas = valor),
        ),
      ],
    ),
  );
}
