import 'package:flutter/foundation.dart';

import '../../../domain/models/usuario.dart';
import '../../../domain/repositories/memes_repository.dart';

class LoginViewModel extends ChangeNotifier {
  LoginViewModel(this._repository);

  final MemesRepository _repository;
  String? _error;

  /// Mensaje del último intento fallido, o `null`.
  String? get error => _error;

  String? validarApodo(String? valor) =>
      (valor == null || valor.trim().isEmpty) ? 'Escribe tu apodo' : null;

  String? validarCorreo(String? valor) {
    final correo = valor?.trim() ?? '';
    if (correo.isEmpty) return 'Escribe tu correo';
    if (!correo.contains('@')) return 'El correo no es válido';
    return null;
  }

  /// Busca al usuario. Devuelve `null` si no existe.
  Usuario? entrar(String apodo, String correo) {
    final usuario = _repository.buscarUsuario(apodo, correo);
    _error = usuario == null
        ? 'No hay ningún usuario con ese apodo y ese correo'
        : null;
    notifyListeners();
    return usuario;
  }
}
