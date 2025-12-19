import 'package:flutter/material.dart';
import '../models/materia.dart';

class MateriaNotasScreen extends StatefulWidget {
  final Materia materia;

  const MateriaNotasScreen({super.key, required this.materia});

  @override
  State<MateriaNotasScreen> createState() => _MateriaNotasScreenState();
}

class _MateriaNotasScreenState extends State<MateriaNotasScreen> {
  late TextEditingController _nota1Controller;
  late TextEditingController _nota2Controller;
  late TextEditingController _nota3Controller;

  String _errorNota1 = '';
  String _errorNota2 = '';
  String _errorNota3 = '';

  @override
  void initState() {
    super.initState();
    _nota1Controller = TextEditingController(
      text: widget.materia.notas.isNotEmpty
          ? widget.materia.notas[0].toString()
          : '',
    );
    _nota2Controller = TextEditingController(
      text: widget.materia.notas.length > 1
          ? widget.materia.notas[1].toString()
          : '',
    );
    _nota3Controller = TextEditingController(
      text: widget.materia.notas.length > 2
          ? widget.materia.notas[2].toString()
          : '',
    );
  }

  @override
  void dispose() {
    _nota1Controller.dispose();
    _nota2Controller.dispose();
    _nota3Controller.dispose();
    super.dispose();
  }

  bool _validarNota(String valor, String nombreNota) {
    if (valor.trim().isEmpty) {
      return true;
    }

    final nota = double.tryParse(valor.trim());

    if (nota == null) {
      setState(() {
        if (nombreNota == 'Nota 1') {
          _errorNota1 = 'Ingresa un número válido';
        } else if (nombreNota == 'Nota 2') {
          _errorNota2 = 'Ingresa un número válido';
        } else {
          _errorNota3 = 'Ingresa un número válido';
        }
      });
      return false;
    }

    if (nota < 0.0 || nota > 5.0) {
      setState(() {
        if (nombreNota == 'Nota 1') {
          _errorNota1 = 'La nota debe estar entre 0.0 y 5.0';
        } else if (nombreNota == 'Nota 2') {
          _errorNota2 = 'La nota debe estar entre 0.0 y 5.0';
        } else {
          _errorNota3 = 'La nota debe estar entre 0.0 y 5.0';
        }
      });
      return false;
    }

    if (nombreNota == 'Nota 1') {
      setState(() => _errorNota1 = '');
    } else if (nombreNota == 'Nota 2') {
      setState(() => _errorNota2 = '');
    } else {
      setState(() => _errorNota3 = '');
    }

    return true;
  }

  void _actualizarNotas() {
    final n1 = double.tryParse(_nota1Controller.text.trim());
    final n2 = double.tryParse(_nota2Controller.text.trim());
    final n3 = double.tryParse(_nota3Controller.text.trim());

    widget.materia.notas.clear();

    if (n1 != null && n1 >= 0.0 && n1 <= 5.0) {
      widget.materia.notas.add(n1);
    }
    if (n2 != null && n2 >= 0.0 && n2 <= 5.0) {
      widget.materia.notas.add(n2);
    }
    if (n3 != null && n3 >= 0.0 && n3 <= 5.0) {
      widget.materia.notas.add(n3);
    }
  }

  void _editarNota(int numeroNota, TextEditingController controller) {
    showDialog(
      context: context,
      builder: (context) {
        final tempController = TextEditingController(text: controller.text);
        return AlertDialog(
          title: Text('Editar Nota $numeroNota'),
          content: TextField(
            controller: tempController,
            decoration: const InputDecoration(
              labelText: 'Ingresa la nota (0.0 - 5.0)',
              border: OutlineInputBorder(),
            ),
            keyboardType:
                const TextInputType.numberWithOptions(decimal: true),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final valor = tempController.text.trim();
                if (valor.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('El campo no puede estar vacío')),
                  );
                  return;
                }

                final nota = double.tryParse(valor);
                if (nota == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Ingresa un número válido')),
                  );
                  return;
                }

                if (nota < 0.0 || nota > 5.0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('La nota debe estar entre 0.0 y 5.0')),
                  );
                  return;
                }

                setState(() {
                  controller.text = valor;
                  _actualizarNotas();
                });

                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Nota $numeroNota actualizada a $valor'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final materia = widget.materia;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ver Notas'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                materia.nombre,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Créditos: ${materia.creditos}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.indigo,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              _construirCartaNota('Nota 1', _nota1Controller, _errorNota1, 1),
              const SizedBox(height: 16),
              _construirCartaNota('Nota 2', _nota2Controller, _errorNota2, 2),
              const SizedBox(height: 16),
              _construirCartaNota('Nota 3', _nota3Controller, _errorNota3, 3),
              const SizedBox(height: 32),
              _construirCardboxPromedio(),
              const SizedBox(height: 16),
              _construirCardboxEstado(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirCartaNota(
    String titulo,
    TextEditingController controller,
    String error,
    int numeroNota,
  ) {
    return Card(
      color: Colors.cyan[100],
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              titulo,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              readOnly: true,
              decoration: InputDecoration(
                labelText: 'Nota (0.0 - 5.0)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                prefixIcon: const Icon(Icons.grade),
                errorText: error.isNotEmpty ? error : null,
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.red, width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Colors.red, width: 2),
                ),
              ),
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: 12),
            Text(
              'Porcentaje: ${(100 / 3).toStringAsFixed(1)}%',
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _editarNota(numeroNota, controller),
                icon: const Icon(Icons.edit),
                label: const Text('Editar nota'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _construirCardboxPromedio() {
    final promedio = widget.materia.notas.isNotEmpty
        ? widget.materia.notas.fold(0.0, (a, b) => a + b) /
            widget.materia.notas.length
        : 0.0;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        border: Border.all(color: Colors.blue, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Promedio Final',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            promedio.toStringAsFixed(2),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: Colors.blue[700],
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }

  Widget _construirCardboxEstado() {
    final promedio = widget.materia.notas.isNotEmpty
        ? widget.materia.notas.fold(0.0, (a, b) => a + b) /
            widget.materia.notas.length
        : 0.0;

    final aprobada = promedio >= 3.0;
    final colorFondo = aprobada ? Colors.green[50] : Colors.red[50];
    final colorBorde = aprobada ? Colors.green : Colors.red;
    final colorTexto = aprobada ? Colors.green[700] : Colors.red[700];
    final estado = aprobada ? '✓ APROBADA' : '✗ REPROBADA';

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorFondo,
        border: Border.all(color: colorBorde, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            'Estado',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Text(
            estado,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: colorTexto,
            ),
          ),
        ],
      ),
    );
  }
}
