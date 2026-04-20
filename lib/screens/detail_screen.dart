import 'package:flutter/material.dart';
import '../models/gasto.dart';

class DetailScreen extends StatelessWidget {
  final Gasto gasto;

  const DetailScreen({super.key, required this.gasto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Titulo: ${gasto.titulo}'),
            Text('Monto: S/ ${gasto.monto}'),
            Text('Categoria: ${gasto.categoria}'),
            Text('Descripcion: ${gasto.descripcion!.isEmpty ? 'Sin descripcion' : gasto.descripcion}'),
          ],
        ),
      ),
    );
  }
}
