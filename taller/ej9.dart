class Archivo {
  String nombre, tipo, ruta;
  double tamaño; // MB
  DateTime fechaCreacion;
  
  Archivo(this.nombre, this.tamaño, this.tipo, this.ruta) {
    fechaCreacion = DateTime.now();
  }
}

List<Archivo> archivos = [];

void main() {
  archivos.add(Archivo("foto.jpg", 2.5, "imagen", "/dcim/foto.jpg"));
  
  // Listar archivos
  archivos.forEach((archivo) => print(archivo.nombre));
  
  // Buscar por tipo
  var imagenes = archivos.where((a) => a.tipo == "imagen").toList();
  
  // Calcular espacio usado
  double espacioTotal = archivos.fold(0, (total, a) => total + a.tamaño);
  print("Espacio usado: ${espacioTotal}MB");
}