class Transaccion {
  String descripcion, categoria;
  double monto;
  DateTime fecha;
  
  Transaccion(this.descripcion, this.monto, this.categoria) {
    fecha = DateTime.now();
  }
}

List<Transaccion> transacciones = [];

void main() {
  transacciones.add(Transaccion("Supermercado", 150.0, "comida"));
  
  // Calcular total gastos
  double totalGastos = transacciones.fold(0, (total, t) => total + t.monto);
  
  // Gastos por categoría
  var gastosComida = transacciones.where((t) => t.categoria == "comida")
                                .fold(0.0, (total, t) => total + t.monto);
  
  print("Total gastos: \$$totalGastos");
}