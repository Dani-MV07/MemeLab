import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../view_models/plantillas_viewmodel.dart';

class PlantillasPantalla extends StatelessWidget {
  const PlantillasPantalla({super.key, required this.viewModel});

  final PlantillasViewModel viewModel;

  void _buscar(BuildContext context, String texto) {
    final consulta = texto.trim();
    context.goNamed(
      'plantillas',
      queryParameters: {if (consulta.isNotEmpty) 'q': consulta},
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Plantillas')),
    body: Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextFormField(
            key: ValueKey(viewModel.consulta),
            initialValue: viewModel.consulta,
            decoration: const InputDecoration(
              labelText: 'Buscar plantilla',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.search,
            onFieldSubmitted: (texto) => _buscar(context, texto),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: viewModel.plantillas.length,
            itemBuilder: (context, index) {
              final plantilla = viewModel.plantillas[index];
              return ListTile(
                leading: SizedBox.square(
                  dimension: 56,
                  child: Image.network(
                    plantilla.imagenUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image_outlined),
                  ),
                ),
                title: Text(plantilla.nombre),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.goNamed(
                  'plantilla',
                  pathParameters: {'id': plantilla.id},
                  queryParameters: {
                    if (viewModel.consulta.isNotEmpty) 'q': viewModel.consulta,
                  },
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}
