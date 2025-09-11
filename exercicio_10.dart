import 'dart:io';
import 'dart:math';

void main() {
  final random = Random();
  int numeroSecreto = random.nextInt(100) + 1;
  int palpite = 0;

  print('Jogo de Adivinhação! Tente adivinhar o número entre 1 e 100.');

  while (palpite != numeroSecreto) {
    stdout.write('Digite seu palpite: ');
    palpite = int.parse(stdin.readLineSync()!);

    if (palpite == numeroSecreto) {
      print('Parabéns! Você acertou o número.');
    } else {
      String dica = palpite > numeroSecreto ? 'Muito alto' : 'Muito baixo';
      print(dica);
    }
  }
}