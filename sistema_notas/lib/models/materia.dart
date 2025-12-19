class Materia {
  String nombre;
  int? creditos;
  List<double> notas;

  Materia({
    required this.nombre,
    this.creditos,
    List<double>? notas,
  }) : notas = notas ?? [];

  double get promedio {
    if (notas.isEmpty) return 0.0;
    double suma = 0;
    for (final n in notas) {
      suma += n;
    }
    return suma / notas.length;
  }

  bool get aprobada => promedio >= 3.0;
}
