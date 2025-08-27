class Ubicacion {
  String nombre, categoria, notas;
  double latitud, longitud;
  
  Ubicacion(this.nombre, this.latitud, this.longitud, this.categoria, this.notas);
}

List<Ubicacion> ubicaciones = [];

void main() {
  // Ejemplo de uso
  ubicaciones.add(Ubicacion("Casa", 4.7110, -74.0721, "casa", "Mi casa"));
  ubicaciones.add(Ubicacion("Oficina", 4.7100, -74.0720, "trabajo", "Oficina principal"));
  
  // Buscar por categoría
  var casas = ubicaciones.where((u) => u.categoria == "casa").toList();
  
  // Calcular distancia aproximada (fórmula simple)
  double distancia = calcularDistancia(ubicaciones[0], ubicaciones[1]);
  print("Distancia: ${distancia.toStringAsFixed(2)} km");
}

double calcularDistancia(Ubicacion u1, Ubicacion u2) {
  // Fórmula simplificada de distancia
  return ((u1.latitud - u2.latitud).abs() + (u1.longitud - u2.longitud).abs()) * 111;
}