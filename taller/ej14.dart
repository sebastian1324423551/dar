class Evento {
  String nombre, ubicacion;
  DateTime fecha;
  List<Usuario> participantes = [];
}

List<Evento> eventos = [];

void main() {
  Evento evento = Evento();
  eventos.add(evento);
  
  // Usuario se registra
  evento.participantes.add(Usuario());
  
  print("Participantes: ${evento.participantes.length}");
}