import 'package:flutter/material.dart';
import '../models/materia.dart';
import 'materia_form_screen.dart';
import 'materia_notas_screen.dart';

class MateriasListScreen extends StatefulWidget {
  const MateriasListScreen({super.key});

  @override
  State<MateriasListScreen> createState() => _MateriasListScreenState();
}

class _MateriasListScreenState extends State<MateriasListScreen> {
  final List<Materia> _materias = [];

  void _agregarMateria(Materia materia) {
    setState(() {
      _materias.add(materia);
    });
  }

  void _eliminarMateria(int index) {
    setState(() {
      _materias.removeAt(index);
    });
  }

  void _irAFormularioNuevaMateria() async {
    final nueva = await Navigator.push<Materia>(
      context,
      MaterialPageRoute(
        builder: (_) => const MateriaFormScreen(),
      ),
    );

    if (nueva != null) {
      _agregarMateria(nueva);
    }
  }

  void _irANotasMateria(Materia materia) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MateriaNotasScreen(materia: materia),
      ),
    );
  }

  void _mostrarConfirmacionEliminar(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar materia'),
        content: Text(
          '¿Estás seguro de que deseas eliminar "${_materias[index].nombre}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              final nombreMateria = _materias[index].nombre;
              _eliminarMateria(index);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$nombreMateria eliminada correctamente'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text(
              'Eliminar',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Notas'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Materias Matriculadas',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _irAFormularioNuevaMateria,
                icon: const Icon(Icons.add),
                label: const Text('Agregar Materia'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
              const SizedBox(height: 24),
              if (_materias.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Text(
                      'No hay materias registradas',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                  ),
                )
              else
                ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: _materias.length,
                  itemBuilder: (context, index) {
                    final materia = _materias[index];
                    return Card(
                      color: Colors.cyan[100],
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    materia.nombre,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.indigo,
                                        ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () =>
                                      _mostrarConfirmacionEliminar(index),
                                  icon: const Icon(Icons.delete),
                                  color: Colors.red,
                                  tooltip: 'Eliminar materia',
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Créditos: ${materia.creditos}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.black54,
                                  ),
                                ),
                                Text(
                                  'Promedio: ${materia.promedio.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () => _irANotasMateria(materia),
                                icon: const Icon(Icons.visibility),
                                label: const Text('Ver notas'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.indigo,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
