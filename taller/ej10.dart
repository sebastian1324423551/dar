class Resena {
  String usuario, comentario;
  int calificacion; // 1-5
  DateTime fecha;
  int utilidad = 0;
  
  Resena(this.usuario, this.calificacion, this.comentario) {
    fecha = DateTime.now();
  }
}

List<Resena> resenas = [];

void main() {
  resenas.add(Resena("user1", 5, "Excelente app"));
  
  // Calcular promedio
  double promedio = resenas.isEmpty ? 0 : 
      resenas.map((r) => r.calificacion).reduce((a, b) => a + b) / resenas.length;
  
  // Filtrar por estrellas
  var cincoEstrellas = resenas.where((r) => r.calificacion == 5).toList();
  
  print("Calificación promedio: $promedio");
}