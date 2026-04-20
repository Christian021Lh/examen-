import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/gasto.dart';
import '../viewmodels/gasto_viewmodel.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();

  String titulo = '';
  double monto = 0;
  String categoria = '';
  String descripcion = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Agregar Gasto')),
      body: SingleChildScrollView( // 🔥 evita error de overflow
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // TITULO
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese un título';
                  }
                  return null;
                },
                onSaved: (value) => titulo = value!.trim(),
              ),

              const SizedBox(height: 12),

              // MONTO
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Monto',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese un monto';
                  }

                  final numero = double.tryParse(value);

                  if (numero == null) {
                    return 'Ingrese un número válido';
                  }

                  if (numero <= 0) {
                    return 'El monto debe ser mayor a 0';
                  }

                  return null;
                },
                onSaved: (value) => monto = double.parse(value!),
              ),

              const SizedBox(height: 12),

              // CATEGORIA
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Categoría',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Ingrese una categoría';
                  }
                  return null;
                },
                onSaved: (value) => categoria = value!.trim(),
              ),

              const SizedBox(height: 12),

              // DESCRIPCION (OPCIONAL)
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Descripción (opcional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                onSaved: (value) => descripcion = value?.trim() ?? '',
              ),

              const SizedBox(height: 20),

              // BOTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      Provider.of<GastoViewModel>(context, listen: false)
                          .agregarGasto(
                        Gasto(
                          titulo: titulo,
                          monto: monto,
                          categoria: categoria,
                          descripcion: descripcion,
                        ),
                      );

                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Guardar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}