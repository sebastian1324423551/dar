import 'dart:io';

void main() {
  
  
  // Solicitar valor del pedido
  double valor = pedirValor();
  
  // Solicitar tipo de servicio
  String tipo = pedirTipo();
  
  // Solicitar calidad de servicio
  String calidad = pedirCalidad();
  
  // Calcular propina y total
  double porcentaje = obtenerPorcentaje(calidad);
  double propina = valor * porcentaje;
  double total = valor + propina;
  
  // Mostrar resultados
  mostrarResultado(valor, tipo, calidad, porcentaje, propina, total);
  
  // Mostrar mensaje
  mostrarMensaje(calidad);
}

double pedirValor() {
  while (true) {
    stdout.write('Valor del pedido: \$');
    String? entrada = stdin.readLineSync();
    try {
      double valor = double.parse(entrada!);
      if (valor > 0) return valor;
      print('El valor debe ser mayor a 0');
    } catch (e) {
      print('Por favor ingrese un número válido');
    }
  }
}

String pedirTipo() {
  print('\nTipos de servicio:');
  print('1. Comida');
  print('2. Farmacia'); 
  print('3. Supermercado');
  
  while (true) {
    stdout.write('Seleccione (1-3): ');
    String? opcion = stdin.readLineSync();
    if (opcion == '1') return 'Comida';
    if (opcion == '2') return 'Farmacia';
    if (opcion == '3') return 'Supermercado';
    print('Opción no válida. Intente de nuevo.');
  }
}

String pedirCalidad() {
  print('\nCalidad del servicio:');
  print('1. Excelente (20%)');
  print('2. Bueno (15%)');
  print('3. Regular (10%)');
  
  while (true) {
    stdout.write('Seleccione (1-3): ');
    String? opcion = stdin.readLineSync();
    if (opcion == '1') return 'Excelente';
    if (opcion == '2') return 'Bueno';
    if (opcion == '3') return 'Regular';
    print('Opción no válida. Intente de nuevo.');
  }
}

double obtenerPorcentaje(String calidad) {
  if (calidad == 'Excelente') return 0.20;
  if (calidad == 'Bueno') return 0.15;
  return 0.10; // Regular
}

void mostrarResultado(double valor, String tipo, String calidad, 
                     double porcentaje, double propina, double total) {
  print('\n--- RESULTADO ---');
  print('Valor pedido: \$${valor.toStringAsFixed(2)}');
  print('Tipo servicio: $tipo');
  print('Calidad: $calidad');
  print('Propina: \$${propina.toStringAsFixed(2)} (${(porcentaje*100).toInt()}%)');
  print('TOTAL: \$${total.toStringAsFixed(2)}');
}

void mostrarMensaje(String calidad) {
  print('\nMensaje:');
  if (calidad == 'Excelente') {
    print('¡Excelente servicio! Gracias por todo ');
  } else if (calidad == 'Bueno') {
    print('Buen servicio. ¡Gracias! ');
  } else {
    print('Gracias por el servicio.');
  }
}