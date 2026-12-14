import 'package:flutter/material.dart';

class ListaEsqueleto extends StatelessWidget {
  const ListaEsqueleto({super.key, this.filas = 6});

  final int filas;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.surfaceContainerHighest;
    Widget caja(double ancho, double alto) => Container(
      width: ancho,
      height: alto,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
    );
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      itemCount: filas,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            caja(56, 56),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                caja(160, 16),
                const SizedBox(height: 8),
                caja(90, 12),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
