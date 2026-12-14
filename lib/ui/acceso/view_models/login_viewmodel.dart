import 'package:flutter/foundation.dart';

import '../../../domain/models/usuario.dart';
import '../../../domain/repositories/memes_repository.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel(this._repository);

  final MemesRepository _repository;
  String? _error;
  bool _enviando = false;
  bool _desechado = false;

  /// Mensaje del último intento fallido, o `null`.
  String? get error => _error;
  bool get enviando => _enviando;

  String? validarApodo(String? valor) =>
      (valor == null || valor.trim().isEmpty) ? 'Escribe tu apodo' : null;

  String? validarCorreo(String? valor) {
    final correo = valor?.trim() ?? '';
    if (correo.isEmpty) return 'Escribe tu correo';
    if (!correo.contains('@')) return 'El correo no es válido';
    return null;
  }

  /// Busca al usuario. Devuelve `null` si no existe o si ha fallado.
  Future<Usuario?> entrar(String apodo, String correo) async {
    _enviando = true;
    _error = null;
    notifyListeners();
    try {
      final usuario = await _repository.buscarUsuario(apodo, correo);
      if (usuario == null) {
        _error = 'No hay ningún usuario con ese apodo y ese correo';
      }
      return usuario;
    } catch (e) {
      debugPrint('No se ha podido buscar el usuario: $e');
      _error = 'No se ha podido comprobar el acceso. Inténtalo de nuevo.';
      return null;
    } finally {
      _enviando = false;
      if (!_desechado) notifyListeners();
    }
  }

  @override
  void dispose() {
    _desechado = true;
    super.dispose();
  }
}
