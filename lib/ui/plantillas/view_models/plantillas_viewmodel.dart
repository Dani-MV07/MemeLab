import 'package:flutter/foundation.dart';

import '../../../domain/models/plantilla.dart';
import '../../../domain/repositories/memes_repository.dart';
import '../../core/estado_carga.dart';

class PlantillasViewModel extends ChangeNotifier {
  PlantillasViewModel(this._repository, {String consulta = ''})
    : consulta = consulta.trim();

  final MemesRepository _repository;

  /// Texto de búsqueda recibido en `?q=`. Vacío si no hay filtro.
  final String consulta;

  static const tiempoLimite = Duration(seconds: 10);

  EstadoCarga _estado = EstadoCarga.cargando;
  List<Plantilla> _plantillas = const [];
  bool _desechado = false;

  EstadoCarga get estado => _estado;
  List<Plantilla> get plantillas => _plantillas;

  /// Primera carga: muestra el estado de carga.
  Future<void> cargar() => _obtener(mostrarCarga: true);

  /// Recarga: conserva los datos visibles mientras espera.
  /// Devuelve `false` si ha fallado.
  Future<bool> recargar() => _obtener(mostrarCarga: false);

  Future<bool> _obtener({required bool mostrarCarga}) async {
    var correcto = true;
    if (mostrarCarga) {
      _estado = EstadoCarga.cargando;
      notifyListeners();
    }
    try {
      final todas = await _repository.obtenerPlantillas().timeout(tiempoLimite);
      final buscado = consulta.toLowerCase();
      _plantillas = List.unmodifiable(
        todas.where((p) => p.nombre.toLowerCase().contains(buscado)),
      );
      _estado = _plantillas.isEmpty ? EstadoCarga.vacio : EstadoCarga.datos;
    } catch (e) {
      debugPrint('No se han podido cargar las plantillas: $e');
      correcto = false;
      // En una recarga con datos visibles, los conservamos.
      if (mostrarCarga || _plantillas.isEmpty) _estado = EstadoCarga.error;
    }
    if (!_desechado) notifyListeners();
    return correcto;
  }

  @override
  void dispose() {
    _desechado = true;
    super.dispose();
  }
}
