class Gasto {
  final String titulo;
  final double monto;
  final String categoria;
  final String? descripcion;

  Gasto({
    required this.titulo,
    required this.monto,
    required this.categoria,
    this.descripcion,
  });
}