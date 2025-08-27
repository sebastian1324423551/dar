import 'dart:io';

void main(){
  stdout.write('Ingrese el monto de la compra: ');
  double montoCompra = double.parse(stdin.readLineSync() ?? '');


  double descuento;
  if (montoCompra <= 50){
    descuento = 0.0;
  } else if(montoCompra <= 100){
    descuento = 0.05;
  } else if(montoCompra <= 200){
    descuento = 0.10;
  }else {
    descuento = 0.15;
  }

  double ahorro = montoCompra * descuento;
  double subtotal = montoCompra - ahorro;
  double iva = subtotal * 0.19;
  double totalFinal = subtotal + iva;


  
  print('El monto de la compra es: $montoCompra');
  print('Monto de compra: ${(descuento * 100).toInt()}%');
  print('Ahorro por descuento: $ahorro');
  print('subtotal: $subtotal');
  print('El iva es del: $iva%');
  print('El omnto final es: $totalFinal');
}
