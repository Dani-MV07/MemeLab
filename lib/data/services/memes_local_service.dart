import 'package:memelab/data/models/plantilla_dto.dart';
import 'package:memelab/data/models/usuario_dto.dart';

class MemesLocalService {
  const MemesLocalService({this.espera = const Duration(milliseconds: 800)});

  /// Tiempo que simula una lectura lenta. Pon `Duration.zero` en las pruebas.
  final Duration espera;

  Future<List<UsuarioDto>> leerUsuarios() async {
    await Future.delayed(espera);
    return const [
      // ... los mismos tres usuarios de antes
    ];
  }

  Future<List<PlantillaDto>> leerPlantillas() async {
    await Future.delayed(espera);
    return const [
      // ... las mismas ocho plantillas de antes
    ];
  }
}
