
import 'dart:io';

void main(){
  stdout.write('Lugar de origen: ');
  String origen = stdin.readLineSync() ?? '';
  
  stdout.write('Lugar de destino: ');
  String destino = stdin.readLineSync() ?? '';
  
  stdout.write('Distancia en km: ');
  double distancia = double.parse(stdin.readLineSync() ?? '0');

  String trasporte = pedirTrasporte();
  String horaDia= pedirHoraDia();

  double tiempo = calcularTiempo(distancia, trasporte, horaDia);
  double costo = calcularCosto(distancia, trasporte, horaDia);

  print('Origen: $origen');
  print('Destino: $destino');
  print('Distancia: ${distancia.toStringAsFixed(1)} km');
  print('Transporte: $trasporte');
  print('Tráfico: $horaDia');
  print('Tiempo estimado: ${tiempo.toStringAsFixed(1)} horas');
  print('Costo estimado: \$${costo.toStringAsFixed(2)}');

}


String pedirTrasporte(){
  print('Medios de trasporte: ');
  print('1. a pie');
  print('2. Biciclata');
  print('3. carro');
  print('4. Trasporte publico');

  while(true) {
    stdout.write('Selecione la opcion: ');
    String? opcion = stdin.readLineSync();
    if (opcion == '1') return 'a pie';
    if (opcion == '2') return 'Bicicleta';
    if (opcion == '3') return 'carro';
    if (opcion == '4') return 'Trasporte publico';
    print('opcion no valida');
  }
}

String pedirHoraDia(){
  print('1. Hora pico');
  print('2. Hora normal');

  stdout.write('Seleccione (1-2): ');
  String opcion = stdin.readLineSync() ?? '';
  return (opcion == '1') ? 'Hora pico' : 'Hora normal';
}

double calcularTiempo(double distancia, String trasporte, String horaDia){
  switch (trasporte){
    case 'A pie': return distancia / 5;
    case 'Bicicleta': return distancia / 15;
    case 'carro':
      return (horaDia == 'Hora pico') ? distancia / 20 : distancia / 50;
    case 'Trasporte publico':
    return (horaDia == 'Hora pico') ? distancia / 15 : distancia / 25;
    default: return distancia / 30;

  }
}

double calcularCosto(double distancia, String trasporte, String horaDia){
  switch (trasporte){
    case 'A pie': return 0;
    case 'Bicicleta': return 0;
    case 'Carro':
      double gasolina = (distancia / 12) * 3.0;
      double peaje = (horaDia == 'Hora pico') ? 2.0 : 0;
      return gasolina + peaje;
    case 'Trasporte publico':
      double base = 0.50;
      double recargo = (horaDia == 'Hora pico') ? 0.30 : 0;
      return base + (distancia * 0.20) + recargo;
    default: return 0;
  }
}