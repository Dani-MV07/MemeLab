import 'package:flutter/material.dart';

import '../../../domain/repositories/memes_repository.dart';
import '../../core/estado_carga.dart';
import '../../core/ui/estado_error.dart';
import '../../core/ui/estado_vacio.dart';
import '../../core/ui/meme_vista.dart';
import '../view_models/detalle_plantilla_viewmodel.dart';

class DetallePlantillaPantalla extends StatefulWidget {
  const DetallePlantillaPantalla({
    super.key,
    required this.repository,
    required this.id,
  });

  final MemesRepository repository;
  final String id;

  @override
  State<DetallePlantillaPantalla> createState() =>
      _DetallePlantillaPantallaState();
}

class _DetallePlantillaPantallaState extends State<DetallePlantillaPantalla> {
  late DetallePlantillaViewModel _viewModel;
  final _superior = TextEditingController();
  final _inferior = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = _crearViewModel()..cargar();
  }

  DetallePlantillaViewModel _crearViewModel() =>
      DetallePlantillaViewModel(widget.repository, widget.id);

  @override
  void didUpdateWidget(DetallePlantillaPantalla anterior) {
    super.didUpdateWidget(anterior);
    if (anterior.id != widget.id) {
      _viewModel.dispose();
      _viewModel = _crearViewModel()..cargar();
    }
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _superior.dispose();
    _inferior.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Crear meme')),
    body: ListenableBuilder(
      listenable: Listenable.merge([_viewModel, _superior, _inferior]),
      builder: (context, _) => switch (_viewModel.estado) {
        EstadoCarga.cargando => const Center(
          child: CircularProgressIndicator(),
        ),
        EstadoCarga.vacio => EstadoVacio(
          icono: Icons.search_off,
          mensaje: 'No existe la plantilla ${widget.id}',
        ),
        EstadoCarga.error => EstadoError(
          mensaje: 'No se ha podido cargar la plantilla.',
          onReintentar: _viewModel.cargar,
        ),
        EstadoCarga.datos => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              _viewModel.plantilla!.nombre,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            MemeVista(
              imagenUrl: _viewModel.plantilla!.imagenUrl,
              textoSuperior: _viewModel.textoMeme(_superior.text),
              textoInferior: _viewModel.textoMeme(_inferior.text),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _superior,
              maxLength: 60,
              decoration: const InputDecoration(labelText: 'Texto de arriba'),
            ),
            TextField(
              controller: _inferior,
              maxLength: 60,
              decoration: const InputDecoration(labelText: 'Texto de abajo'),
            ),
          ],
        ),
      },
    ),
  );
}
