import 'package:flutter/material.dart';
import 'screens/materias_list_screen.dart';

void main() {
  runApp(const SistemaNotasApp());
}

class SistemaNotasApp extends StatelessWidget {
  const SistemaNotasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sistema de Notas',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MateriasListScreen(),
    );
  }
}
