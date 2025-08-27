
class Servicio {
  String nombre;
  double precio;
}

class Prestador {
  String nombre;
  double calificacion = 5.0;
}

List<Servicio> servicios = [];

void main() {
  servicios.add(Servicio());
  
  // Buscar servicios
  var serviciosBaratos = servicios.where((s) => s.precio < 50).toList();
  
  print("Servicios disponibles: ${servicios.length}");
}