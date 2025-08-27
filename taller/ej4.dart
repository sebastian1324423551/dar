import 'dart:io';

void main(){
  stdout.write('Ingrese el nombre de la red: ');
  String nombreRed = stdin.readLineSync() ?? '';

  stdout.write('Ingrese la contraseña: ');
  String password = stdin.readLineSync() ?? '';

  String seguridad = tipoSeguridad();

  String codigoQR = generarCodigoQR(nombreRed, password, seguridad);


  print('Nombre de la red: $nombreRed');
  print('Nombre de la contraseña: $password');
  print('tipo de seguridad: $seguridad');
  print('codigo QR: $codigoQR');

  mostrarInstrucciones();
}

String tipoSeguridad(){
  print('tipo de seguridad: ');
  print('1. WPA');
  print('2. WEP');
  print('3. abierta');

  while(true){
    stdout.write('Seleccione el tipo de seguridad:');
    String? opcion = stdin.readLineSync();
    if (opcion == '1') return 'WPA';
    if (opcion == '2') return 'WEP';
    if (opcion == '3') return 'abierta';
    print('opcion no valida');
  }
}

String generarCodigoQR(String nombreRed, String password, String seguridad){
  return 'Wifi: $nombreRed; $seguridad, $password;;';
}

void mostrarInstrucciones() {
  print(' Para Android:');
  print('1. Abre la cámara o app de escanear QR');
  print('2. Escanea el código QR');
  print('3. Toca la notificación para conectarse');
  
  print(' Para iPhone:');
  print('1. Abre la app Cámara');
  print('2. Enfoca el código QR');
  print('3. Toca la notificación WiFi');
  
  print(' Para todos los dispositivos:');
  print(' Puedes usar apps como: QR Scanner, QR Code Reader');
  print(' El código QR contiene toda la información de la red');
}