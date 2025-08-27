import 'dart:io';

class Notificacion {
  String titulo, mensaje, tipo;
  DateTime fecha = DateTime.now();
  bool leida = false;
  
  Notificacion(this.titulo, this.mensaje, this.tipo);
  
  void marcarLeida() => leida = true;
  
  @override
  String toString() => '[$tipo] $titulo - ${leida ? "LEÍDA" : "NO LEÍDA"}';
}

List<Notificacion> notifs = [];

void main() {
  while (true) {
    print('\n1. Crear 2. Marcar leída 3. Filtrar 4. Stats 5. Salir');
    String op = stdin.readLineSync() ?? '';
    
    if (op == '1') crearNotif();
    if (op == '2') marcarLeida();
    if (op == '3') filtrar();
    if (op == '4') stats();
    if (op == '5') break;
  }
}

void crearNotif() {
  stdout.write('Título: '); String titulo = stdin.readLineSync() ?? '';
  stdout.write('Mensaje: '); String mensaje = stdin.readLineSync() ?? '';
  stdout.write('Tipo (1=info 2=adv 3=error): '); String tipoOp = stdin.readLineSync() ?? '';
  
  String tipo = 'info';
  if (tipoOp == '2') tipo = 'advertencia';
  if (tipoOp == '3') tipo = 'error';
  
  notifs.add(Notificacion(titulo, mensaje, tipo));
  print('Notificación creada');
}

void marcarLeida() {
  for (int i = 0; i < notifs.length; i++) {
    print('${i+1}. ${notifs[i]}');
  }
  stdout.write('Número: '); int idx = int.parse(stdin.readLineSync() ?? '0') - 1;
  notifs[idx].marcarLeida();
}

void filtrar() {
  stdout.write('Tipo (1=info 2=adv 3=error): '); String tipoOp = stdin.readLineSync() ?? '';
  String tipo = 'info';
  if (tipoOp == '2') tipo = 'advertencia';
  if (tipoOp == '3') tipo = 'error';
  
  for (var n in notifs) {
    if (n.tipo == tipo) print(n);
  }
}

void stats() {
  int total = notifs.length;
  int leidas = notifs.where((n) => n.leida).length;
  int info = notifs.where((n) => n.tipo == 'info').length;
  int adv = notifs.where((n) => n.tipo == 'advertencia').length;
  int error = notifs.where((n) => n.tipo == 'error').length;
  
  print('Total: $total | Leídas: $leidas');
  print('Info: $info | Adv: $adv | Error: $error');
}











