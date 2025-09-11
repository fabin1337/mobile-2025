import 'dart:io';

void main() {
  print('Digite sua idade:');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Idade inválida.');
    return;
  }

  int? idade = int.tryParse(input);

  if (idade == null) {
    print('Por favor, insira um número válido.');
    return;
  }

  if (idade >= 16) {
    print('Você está apto(a) a votar este ano.');
  } else {
    print('Você não está apto(a) a votar este ano.');
  }
} 
