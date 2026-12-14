import '../../../domain/models/plantilla.dart';
import '../../../domain/repositories/memes_repository.dart';

class DetallePlantillaViewModel {
  DetallePlantillaViewModel(MemesRepository repository, this.id)
    : plantilla = repository
          .obtenerPlantillas()
          .where((p) => p.id == id)
          .firstOrNull;

  /// Identificador recibido en la URL (`/plantillas/:id`).
  final String id;

  /// `null` si no existe ninguna plantilla con ese identificador.
  final Plantilla? plantilla;

  /// El texto del meme, en mayúsculas como en los memes clásicos.
  String textoMeme(String texto) => texto.trim().toUpperCase();
}
