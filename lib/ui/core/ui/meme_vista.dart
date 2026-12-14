import 'package:flutter/material.dart';

/// Una plantilla con el texto superior y el inferior encima.
class MemeVista extends StatelessWidget {
  const MemeVista({
    super.key,
    required this.imagenUrl,
    this.textoSuperior = '',
    this.textoInferior = '',
  });

  final String imagenUrl;
  final String textoSuperior;
  final String textoInferior;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Image.network(
        imagenUrl,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        loadingBuilder: (context, imagen, progreso) => progreso == null
            ? imagen
            : const AspectRatio(
                aspectRatio: 4 / 3,
                child: Center(child: CircularProgressIndicator()),
              ),
        errorBuilder: (context, error, stackTrace) => const AspectRatio(
          aspectRatio: 4 / 3,
          child: Center(child: Icon(Icons.broken_image_outlined, size: 48)),
        ),
      ),
      Positioned(top: 8, left: 8, right: 8, child: _TextoMeme(textoSuperior)),
      Positioned(
        bottom: 8,
        left: 8,
        right: 8,
        child: _TextoMeme(textoInferior),
      ),
    ],
  );
}

class _TextoMeme extends StatelessWidget {
  const _TextoMeme(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) => Text(
    texto,
    textAlign: TextAlign.center,
    style: const TextStyle(
      color: Colors.white,
      fontSize: 26,
      fontWeight: FontWeight.w900,
      height: 1.1,
      // Cuatro sombras negras desplazadas dibujan el borde del texto.
      shadows: [
        Shadow(offset: Offset(-2, -2)),
        Shadow(offset: Offset(2, -2)),
        Shadow(offset: Offset(-2, 2)),
        Shadow(offset: Offset(2, 2)),
      ],
    ),
  );
}
