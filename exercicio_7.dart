import 'dart:io';

void main() {
  double saldo = 1000.0;

  print('Caixa Eletrônico');
  print('1 - Saldo');
  print('2 - Saque');
  print('3 - Depósito');

  stdout.write('Escolha uma opção: ');
  int opcao = int.parse(stdin.readLineSync()!);

  switch (opcao) {
    case 1:
      print('Saldo atual: R\$ ${saldo.toStringAsFixed(2)}');
      break;
    case 2:
      stdout.write('Digite o valor para saque: ');
      double valorSaque = double.parse(stdin.readLineSync()!);
      if (valorSaque <= saldo) {
        saldo -= valorSaque;
        print('Saque realizado com sucesso.');
      } else {
        print('Saldo insuficiente.');
      }
      print('Saldo atual: R\$ ${saldo.toStringAsFixed(2)}');
      break;
    case 3:
      stdout.write('Digite o valor para depósito: ');
      double valorDeposito = double.parse(stdin.readLineSync()!);
      saldo += valorDeposito;
      print('Depósito realizado com sucesso.');
      print('Saldo atual: R\$ ${saldo.toStringAsFixed(2)}');
      break;
    default:
      print('Opção inválida');
  }
}