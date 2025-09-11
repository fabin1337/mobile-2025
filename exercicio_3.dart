import 'dart:io';

void main() {
  // Solicita o peso do usuário
  stdout.write('Digite o peso (kg): ');
  String? pesoInput = stdin.readLineSync();

  // Solicita a altura do usuário
  stdout.write('Digite a altura (m): ');
  String? alturaInput = stdin.readLineSync();

  if (pesoInput == null || alturaInput == null || pesoInput.isEmpty || alturaInput.isEmpty) {
    print('Entrada inválida.');
    return;
  }

  // Converte as entradas para double, substituindo vírgula por ponto se necessário
  double peso = double.tryParse(pesoInput.replaceAll(',', '.')) ?? -1;
  double altura = double.tryParse(alturaInput.replaceAll(',', '.')) ?? -1;

  if (peso <= 0 || altura <= 0) {
    print('Peso e altura devem ser números positivos.');
    return;
  }

  // Calcula o IMC
  double imc = peso / (altura * altura);

  // Classifica o IMC
  String classificacao;

  if (imc < 18.5) {
    classificacao = 'Abaixo do peso';
  } else if (imc < 25.0) {
    classificacao = 'Peso normal';
  } else if (imc < 30.0) {
    classificacao = 'Sobrepeso';
  } else if (imc < 35.0) {
    classificacao = 'Obesidade grau 1';
  } else if (imc < 40.0) {
    classificacao = 'Obesidade grau 2';
  } else {
    classificacao = 'Obesidade grau 3';
  }

  // Exibe o resultado
  print('IMC: ${imc.toStringAsFixed(2)}');
  print('Classificação: $classificacao');
}