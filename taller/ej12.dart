class Usuario {
  String nombre;
  double reputacion = 5.0;
}

class Libro {
  String titulo, autor;
  Usuario dueno;
}

List<Libro> librosDisponibles = [];

void main() {
  Usuario user1 = Usuario();
  Libro libro = Libro();
  libro.dueno = user1;
  
  librosDisponibles.add(libro);
  
  // Buscar libros
  var librosUsuario = librosDisponibles.where((l) => l.dueno.nombre == "Juan").toList();
}