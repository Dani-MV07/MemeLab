import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:memelab/ui/core/redireccion_session.dart';
import 'package:memelab/ui/core/view_models/session_viewmodel.dart';

import '../../domain/repositories/memes_repository.dart';
import '../acceso/ui/login_pantalla.dart';
import '../ajustes/ui/ajustes_pantalla.dart';
import '../mis_memes/ui/mis_memes_pantalla.dart';
import '../muro/ui/muro_pantalla.dart';
import '../plantillas/ui/detalle_plantilla_pantalla.dart';
import '../plantillas/ui/plantillas_pantalla.dart';
import '../plantillas/view_models/detalle_plantilla_viewmodel.dart';
import '../plantillas/view_models/plantillas_viewmodel.dart';
import 'ui/menu_principal.dart';

GoRouter crearRouter({
  required MemesRepository repository,
  required SesionViewModel sesion,
}) => GoRouter(
  initialLocation: rutaPlantillas,
  refreshListenable: sesion,
  redirect: (context, state) =>
      redireccionSesion(sesionActiva: sesion.activa, ubicacion: state.uri),
  routes: [
    GoRoute(path: '/', redirect: (context, state) => rutaPlantillas),
    GoRoute(
      path: rutaLogin,
      name: 'login',
      builder: (context, state) =>
          LoginPantalla(repository: repository, onLogin: sesion.iniciarSesion),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          MenuPrincipal(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: rutaPlantillas,
              name: 'plantillas',
              builder: (context, state) => PlantillasPantalla(
                viewModel: PlantillasViewModel(
                  repository,
                  consulta: state.uri.queryParameters['q'] ?? '',
                ),
              ),
              routes: [
                GoRoute(
                  path: ':id',
                  name: 'plantilla',
                  builder: (context, state) => DetallePlantillaPantalla(
                    viewModel: DetallePlantillaViewModel(
                      repository,
                      state.pathParameters['id']!,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/muro',
              name: 'muro',
              builder: (context, state) => const MuroPantalla(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: rutaMisMemes,
              name: 'mis-memes',
              builder: (context, state) {
                final usuario = sesion.usuario;
                if (usuario == null) return const SizedBox.shrink();
                return MisMemesPantalla(
                  usuario: usuario,
                  onSalir: sesion.cerrarSesion,
                );
              },
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/ajustes',
              name: 'ajustes',
              builder: (context, state) => const AjustesPantalla(),
            ),
          ],
        ),
      ],
    ),
  ],
);
