import '../models/plantilla.dart';
import '../models/usuario.dart';

abstract class MemesRepository {
  List<Plantilla> obtenerPlantillas();
  Usuario? buscarUsuario(String apodo, String correo);
}
