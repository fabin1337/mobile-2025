import 'dart:io';

void main() {
  // Solicita a primeira nota
  stdout.write('Digite a primeira nota: ');
  double nota1 = double.parse(stdin.readLineSync()!);

  // Solicita a segunda nota
  stdout.write('Digite a segunda nota: ');
  double nota2 = double.parse(stdin.readLineSync()!);

  // Calcula a média
  double media = (nota1 + nota2) / 2;

  // Verifica a situação do aluno
  if (media >= 7) {
    print('Média: $media - Aluno aprovado.');
  } else if (media >= 4) {
    print('Média: $media - Aluno em recuperação.');
  } else {
    print('Média: $media - Aluno reprovado.');
  }
}