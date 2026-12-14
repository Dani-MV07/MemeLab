import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../domain/repositories/memes_repository.dart';
import '../../core/estado_carga.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/lista_esqueleto.dart';
import '../view_models/plantillas_viewmodel.dart';

class PlantillasPantalla extends StatefulWidget {
  const PlantillasPantalla({
    super.key,
    required this.repository,
    required this.consulta,
  });

  final MemesRepository repository;
  final String consulta;

  @override
  State<PlantillasPantalla> createState() => _PlantillasPantallaState();
}

class _PlantillasPantallaState extends State<PlantillasPantalla> {
  late PlantillasViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = PlantillasViewModel(
      widget.repository,
      consulta: widget.consulta,
    )..cargar();
  }

  @override
  void didUpdateWidget(PlantillasPantalla anterior) {
    super.didUpdateWidget(anterior);
    if (anterior.consulta != widget.consulta) {
      _viewModel.dispose();
      _viewModel = PlantillasViewModel(
        widget.repository,
        consulta: widget.consulta,
      )..cargar();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    super.dispose();
  }

  Map<String, String> get _filtro => {
    if (_viewModel.consulta.isNotEmpty) 'q': _viewModel.consulta,
  };

  Future<void> _recargar() async {
    final correcto = await _viewModel.recargar();
    if (!correcto && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se ha podido actualizar la lista')),
      );
    }
  }

  void _buscar(String texto) {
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
            key: ValueKey(widget.consulta),
            initialValue: widget.consulta,
            decoration: const InputDecoration(
              labelText: 'Buscar plantilla',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.search,
            onFieldSubmitted: _buscar,
          ),
        ),
        Expanded(
          child: ListenableBuilder(
            listenable: _viewModel,
            builder: (context, _) => switch (_viewModel.estado) {
              EstadoCarga.cargando => const ListaEsqueleto(),
              EstadoCarga.vacio => EstadoVacio(
                icono: Icons.search_off,
                mensaje: widget.consulta.isEmpty
                    ? 'Todavía no hay plantillas'
                    : 'Ninguna plantilla coincide con la búsqueda',
              ),
              EstadoCarga.error => EstadoError(
                mensaje: 'No se han podido cargar las plantillas.',
                onReintentar: _viewModel.cargar,
              ),
              EstadoCarga.datos => RefreshIndicator(
                onRefresh: _recargar,
                child: ListView.builder(
                  itemCount: _viewModel.plantillas.length,
                  itemBuilder: (context, index) {
                    final plantilla = _viewModel.plantillas[index];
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
                        queryParameters: _filtro,
                      ),
                    );
                  },
                ),
              ),
            },
          ),
        ),
      ],
    ),
  );
}
