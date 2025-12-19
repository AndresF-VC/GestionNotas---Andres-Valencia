import 'package:flutter/material.dart';
import '../models/materia.dart';

class MateriaFormScreen extends StatefulWidget {
  const MateriaFormScreen({super.key});

  @override
  State<MateriaFormScreen> createState() => _MateriaFormScreenState();
}

class _MateriaFormScreenState extends State<MateriaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _creditosController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _creditosController.dispose();
    super.dispose();
  }

  void _guardar() {
    if (_formKey.currentState?.validate() != true) return;

    final nombre = _nombreController.text.trim();
    final creditos = int.parse(_creditosController.text.trim());

    final nuevaMateria = Materia(
      nombre: nombre,
      creditos: creditos,
    );

    Navigator.pop(context, nuevaMateria);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nueva materia'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Campo Nombre
              TextFormField(
                controller: _nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre de la materia',
                  prefixIcon: const Icon(Icons.school),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Por favor, ingresa el nombre de la materia';
                  }
                  if (value.trim().length < 3) {
                    return 'El nombre debe tener al menos 3 caracteres';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Campo Créditos (OBLIGATORIO)
              TextFormField(
                controller: _creditosController,
                decoration: InputDecoration(
                  labelText: 'Créditos (obligatorio)',
                  prefixIcon: const Icon(Icons.numbers),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Los créditos son obligatorios';
                  }

                  final creditos = int.tryParse(value.trim());
                  if (creditos == null) {
                    return 'Ingresa un número válido para los créditos';
                  }

                  if (creditos <= 0) {
                    return 'Los créditos deben ser mayores a 0';
                  }

                  if (creditos > 10) {
                    return 'Los créditos no deben exceder 10';
                  }

                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Botón Guardar
              ElevatedButton(
                onPressed: _guardar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Guardar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
