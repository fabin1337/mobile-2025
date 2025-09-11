import 'dart:io';

void main() {
  stdout.write('Digite o lado 1: ');
  double lado1 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite o lado 2: ');
  double lado2 = double.parse(stdin.readLineSync()!);

  stdout.write('Digite o lado 3: ');
  double lado3 = double.parse(stdin.readLineSync()!);

  bool formaTriangulo = (lado1 + lado2 > lado3) &&
      (lado1 + lado3 > lado2) &&
      (lado2 + lado3 > lado1);

  if (!formaTriangulo) {
    print('Os lados não formam um triângulo.');
  } else {
    if (lado1 == lado2 && lado2 == lado3) {
      print('Triângulo Equilátero');
    } else if (lado1 == lado2 || lado1 == lado3 || lado2 == lado3) {
      print('Triângulo Isósceles');
    } else {
      print('Triângulo Escaleno');
    }
  }
}