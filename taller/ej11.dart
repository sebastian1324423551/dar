class Usuario {
  String nombre;
  List<Curso> cursosInscritos = [];
}

class Curso {
  String titulo;
  List<Leccion> lecciones = [];
}

class Leccion {
  String titulo;
  bool completada = false;
}

void main() {
  Usuario user = Usuario();
  Curso curso = Curso();
  curso.lecciones.add(Leccion());
  
  user.cursosInscritos.add(curso);
  
  // Marcar lección como completada
  curso.lecciones[0].completada = true;
  
  // Calcular progreso
  double progreso = curso.lecciones.where((l) => l.completada).length / 
                    curso.lecciones.length * 100;
  print("Progreso: ${progreso.toStringAsFixed(1)}%");
}