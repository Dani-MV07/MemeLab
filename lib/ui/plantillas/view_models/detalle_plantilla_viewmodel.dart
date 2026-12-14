import 'package:flutter/foundation.dart';

import '../../../domain/models/plantilla.dart';
import '../../../domain/repositories/memes_repository.dart';
import '../../core/estado_carga.dart';

class DetallePlantillaViewModel extends ChangeNotifier {
  DetallePlantillaViewModel(this._repository, this.id);

  final MemesRepository _repository;

  /// Identificador recibido en la URL (`/plantillas/:id`).
  final String id;

  EstadoCarga _estado = EstadoCarga.cargando;
  Plantilla? _plantilla;
  bool _desechado = false;

  EstadoCarga get estado => _estado;
  Plantilla? get plantilla => _plantilla;

  /// El texto del meme, en mayúsculas como en los memes clásicos.
  String textoMeme(String texto) => texto.trim().toUpperCase();

  Future<void> cargar() async {
    _estado = EstadoCarga.cargando;
    notifyListeners();
    try {
      final plantillas = await _repository.obtenerPlantillas();
      _plantilla = plantillas.where((p) => p.id == id).firstOrNull;
      _estado = _plantilla == null ? EstadoCarga.vacio : EstadoCarga.datos;
    } catch (_) {
      _estado = EstadoCarga.error;
    }
    if (!_desechado) notifyListeners();
  }

  @override
  void dispose() {
    _desechado = true;
    super.dispose();
  }
}
