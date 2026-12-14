import '../models/plantilla.dart';
import '../models/usuario.dart';

abstract class MemesRepository {
  Future<List<Plantilla>> obtenerPlantillas();
  Future<Usuario?> buscarUsuario(String apodo, String correo);
}
