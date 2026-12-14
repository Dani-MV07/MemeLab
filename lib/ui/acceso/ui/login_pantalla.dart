import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memelab/ui/core/redireccion_session.dart';

import '../../../domain/models/usuario.dart';
import '../../../domain/repositories/memes_repository.dart';
import '../view_models/login_viewmodel.dart';

class LoginPantalla extends StatefulWidget {
  const LoginPantalla({
    super.key,
    required this.repository,
    required this.onLogin,
  });

  final MemesRepository repository;
  final ValueChanged<Usuario> onLogin;

  @override
  State<LoginPantalla> createState() => _LoginPantallaState();
}

class _LoginPantallaState extends State<LoginPantalla> {
  late final LoginViewModel _viewModel;
  final _formKey = GlobalKey<FormState>();
  final _apodo = TextEditingController();
  final _correo = TextEditingController();

  @override
  void initState() {
    super.initState();
    _viewModel = LoginViewModel(widget.repository);
  }

  @override
  void dispose() {
    _viewModel.dispose();
    _apodo.dispose();
    _correo.dispose();
    super.dispose();
  }

  Future<void> _entrar() async {
    if (!_formKey.currentState!.validate()) return;
    final usuario = await _viewModel.entrar(_apodo.text, _correo.text);
    if (!mounted || usuario == null) return;
    widget.onLogin(usuario);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Entrar en MemeLab'),
      leading: IconButton(
        tooltip: 'Volver a las plantillas',
        icon: const Icon(Icons.close),
        onPressed: () => context.go(rutaPlantillas),
      ),
    ),
    body: ListenableBuilder(
      listenable: _viewModel,
      builder: (context, _) => Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            TextFormField(
              controller: _apodo,
              decoration: const InputDecoration(
                labelText: 'Apodo',
                prefixIcon: Icon(Icons.alternate_email),
              ),
              validator: _viewModel.validarApodo,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _correo,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo',
                prefixIcon: Icon(Icons.mail_outline),
              ),
              validator: _viewModel.validarCorreo,
            ),
            const SizedBox(height: 16),
            if (_viewModel.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _viewModel.error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            FilledButton.icon(
              onPressed: _viewModel.enviando ? null : _entrar,
              icon: _viewModel.enviando
                  ? const SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.login),
              label: const Text('Entrar'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Usuarios de ejemplo: ana / ana@memelab.es, '
              'pau / pau@memelab.es, lucia / lucia@memelab.es',
            ),
          ],
        ),
      ),
    ),
  );
}
