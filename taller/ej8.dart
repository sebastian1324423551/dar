class Cancion {
  String titulo, artista, genero;
  int duracion; // segundos
  double calificacion;
  
  Cancion(this.titulo, this.artista, this.duracion, this.genero, this.calificacion);
}

class Playlist {
  String nombre;
  List<Cancion> canciones = [];
  
  Playlist(this.nombre);
  
  void agregarCancion(Cancion cancion) => canciones.add(cancion);
  void quitarCancion(Cancion cancion) => canciones.remove(cancion);
  
  int duracionTotal() => canciones.fold(0, (total, c) => total + c.duracion);
  
  List<Cancion> filtrarPorGenero(String genero) {
    return canciones.where((c) => c.genero == genero).toList();
  }
}

void main() {
  Playlist miLista = Playlist("Favoritas");
  miLista.agregarCancion(Cancion("Song1", "Artista1", 180, "Pop", 4.5));
  print("Duración total: ${miLista.duracionTotal()} segundos");
}