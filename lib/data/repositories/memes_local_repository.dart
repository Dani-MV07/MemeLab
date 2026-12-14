import '../../domain/models/plantilla.dart';
import '../../domain/models/usuario.dart';
import '../../domain/repositories/memes_repository.dart';
import '../models/plantilla_dto.dart';
import '../models/usuario_dto.dart';
import '../services/memes_local_service.dart';

class MemesLocalRepository implements MemesRepository {
  const MemesLocalRepository(this._servicio);

  final MemesLocalService _servicio;

  @override
  List<Plantilla> obtenerPlantillas() =>
      List.unmodifiable(_servicio.leerPlantillas().map(_aPlantilla));

  @override
  Usuario? buscarUsuario(String apodo, String correo) {
    final apodoBuscado = apodo.trim().toLowerCase();
    final correoBuscado = correo.trim().toLowerCase();
    for (final dto in _servicio.leerUsuarios()) {
      if (dto.alias == apodoBuscado &&
          dto.email.toLowerCase() == correoBuscado) {
        return _aUsuario(dto);
      }
    }
    return null;
  }

  Plantilla _aPlantilla(PlantillaDto dto) => Plantilla(
    id: dto.codigo.toString(),
    nombre: dto.titulo,
    imagenUrl: dto.url,
  );

  Usuario _aUsuario(UsuarioDto dto) => Usuario(
    id: dto.codigo.toString(),
    apodo: dto.alias,
    nombre: dto.nombre,
    correo: dto.email,
  );
}
