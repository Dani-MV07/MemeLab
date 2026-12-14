import '../../../domain/models/plantilla.dart';
import '../../../domain/repositories/memes_repository.dart';

class PlantillasViewModel {
  PlantillasViewModel(MemesRepository repository, {String consulta = ''})
    : consulta = consulta.trim(),
      plantillas = List.unmodifiable(
        repository.obtenerPlantillas().where(
          (p) => p.nombre.toLowerCase().contains(consulta.trim().toLowerCase()),
        ),
      );

  /// Texto de búsqueda recibido en `?q=`. Vacío si no hay filtro.
  final String consulta;
  final List<Plantilla> plantillas;
}
