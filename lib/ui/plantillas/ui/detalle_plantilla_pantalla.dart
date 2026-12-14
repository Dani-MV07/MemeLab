import 'package:flutter/material.dart';

import '../../core/ui/meme_vista.dart';
import '../view_models/detalle_plantilla_viewmodel.dart';

class DetallePlantillaPantalla extends StatefulWidget {
  const DetallePlantillaPantalla({super.key, required this.viewModel});

  final DetallePlantillaViewModel viewModel;

  @override
  State<DetallePlantillaPantalla> createState() =>
      _DetallePlantillaPantallaState();
}

class _DetallePlantillaPantallaState extends State<DetallePlantillaPantalla> {
  final _superior = TextEditingController();
  final _inferior = TextEditingController();

  @override
  void dispose() {
    _superior.dispose();
    _inferior.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = widget.viewModel;
    final plantilla = viewModel.plantilla;
    return Scaffold(
      appBar: AppBar(title: const Text('Crear meme')),
      body: plantilla == null
          ? Center(child: Text('No existe la plantilla ${viewModel.id}'))
          : ListenableBuilder(
              listenable: Listenable.merge([_superior, _inferior]),
              builder: (context, _) => ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Text(
                    plantilla.nombre,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  MemeVista(
                    imagenUrl: plantilla.imagenUrl,
                    textoSuperior: viewModel.textoMeme(_superior.text),
                    textoInferior: viewModel.textoMeme(_inferior.text),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _superior,
                    maxLength: 60,
                    decoration: const InputDecoration(
                      labelText: 'Texto de arriba',
                    ),
                  ),
                  TextField(
                    controller: _inferior,
                    maxLength: 60,
                    decoration: const InputDecoration(
                      labelText: 'Texto de abajo',
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
