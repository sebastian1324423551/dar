import 'dart:io';

void main(){
  stdout.write('Ingrese tu contraseña: ');
  String password = stdin.readLineSync() ?? '';

  evaluarPassword(password);
}
void evaluarPassword(String password){
  bool tieneLongitud = password.length >= 8;
  bool tieneMayusculas = password.contains(RegExp(r'[A-Z]'));// Verifica si la contraseña contiene ALGUNA letra mayúscula
  bool tieneMinusculas = password.contains(RegExp(r'[a-z]'));RegExp(r'[A-Z]');  // Busca ANY letra mayúscula (A hasta Z)
  bool tieneNumeros = password.contains(RegExp(r'[0-9]'));
  bool tieneEspeciales = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

  int requisitosCumplidos = 0;
  if (tieneLongitud) requisitosCumplidos++;
  if (tieneMayusculas) requisitosCumplidos++;
  if (tieneMinusculas) requisitosCumplidos++;
  if (tieneNumeros) requisitosCumplidos++;
  if (tieneEspeciales) requisitosCumplidos++;

  String fortaleza;
  if (requisitosCumplidos <=1){
    fortaleza = 'Muy Debil';
  } else if (requisitosCumplidos <=2){
    fortaleza = 'Debil';
  } else if (requisitosCumplidos <=3){
    fortaleza = 'Media';
  } else if (requisitosCumplidos <=4) {
    fortaleza = 'Fuerte';
  } else {
    fortaleza = 'Muy Fuerte';
  }

  print('Longitud: ${password.length} caracteres');
  print('Fotaleza: $fortaleza');
  print('Puntos: $requisitosCumplidos/5');

  print('Verificacion');
  print('Longitud minima (8+): ${tieneLongitud ? "Si" : "No"}'); //tieneLongitud: Variable boolean (true/false)
  print('Letras Mayusculas: ${tieneMayusculas ? "Si" : "No"}'); //?: Significa "ENTONCES"
  print('Letras Minusculas: ${tieneMinusculas ? "Si" : "No"}'); //"SÍ": Lo que se muestra si es true
  print('Numeros: ${tieneNumeros ? "Si" : "No"}'); //:: Significa "SINO"
  print('Cracteres Especiales: ${tieneEspeciales ? "Si" : "No"}'); //"NO": Lo que se muestra si es false

  if (requisitosCumplidos < 5) {
    print('Sugerencias');
    if (!tieneLongitud) print('Usa al menos 8 Caracteres'); //El ! en Dart significa "NO" o "el valor contrario". Es el operador de negación lógica.
    if (!tieneMayusculas) print('Agrega letras mayusculas'); //!tieneMinusculas = "NO tiene minúsculas"
    if (!tieneMinusculas) print(' Agrega letras minúsculas');
    if (!tieneNumeros) print(' Incluye números (123)');
    if (!tieneEspeciales) print(' Usa símbolos (!@#)');
    print("Ejemplo de contraseña segura: 'M1#contra\$eña!'");


  }else {
    print('Tu contraseña es segura');
  }
}
