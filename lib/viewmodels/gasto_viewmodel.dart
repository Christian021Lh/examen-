import 'package:flutter/material.dart';
import '../models/gasto.dart';

class GastoViewModel extends ChangeNotifier {
  final List<Gasto> _gastos = [];

  List<Gasto> get gastos => _gastos;

  void agregarGasto(Gasto gasto) {
    _gastos.add(gasto);
    notifyListeners();
  }

  void eliminarGasto(int index) {
    _gastos.removeAt(index);
    notifyListeners();
  }

  double get total =>
      _gastos.fold(0, (sum, item) => sum + item.monto);
}