import 'package:flutter/foundation.dart';

import '../../../domain/models/usuario.dart';

class SesionViewModel extends ChangeNotifier {
  Usuario? _usuario;

  Usuario? get usuario => _usuario;
  bool get activa => _usuario != null;

  void iniciarSesion(Usuario usuario) {
    _usuario = usuario;
    notifyListeners();
  }

  void cerrarSesion() {
    _usuario = null;
    notifyListeners();
  }
}
