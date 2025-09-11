import 'dart:io';

void main() {
  // Solicita o valor da compra ao usuário
  stdout.write('Digite o valor da compra: R\$ ');
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print('Valor inválido.');
    return;
  }

  // Converte a entrada para double
  double valorCompra = double.tryParse(input.replaceAll(',', '.')) ?? -1;

  if (valorCompra < 0) {
    print('Valor inválido.');
    return;
  }

  // Verifica se o valor é maior que 100 para aplicar o desconto
  if (valorCompra > 100) {
    double desconto = valorCompra * 0.10;
    double valorFinal = valorCompra - desconto;
    print('Valor original: R\$ ${valorCompra.toStringAsFixed(2)}');
    print('Desconto de 10% aplicado: R\$ ${desconto.toStringAsFixed(2)}');
    print('Valor final com desconto: R\$ ${valorFinal.toStringAsFixed(2)}');
  } else {
    print('Valor da compra: R\$ ${valorCompra.toStringAsFixed(2)}');
  }
}