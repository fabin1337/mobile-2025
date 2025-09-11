import 'dart:io';

void main() {
  // Solicita o nome de usuário
  stdout.write('Digite o nome de usuário: ');
  String usuario = stdin.readLineSync()!;

  // Solicita a senha
  stdout.write('Digite a senha: ');
  String senha = stdin.readLineSync()!;

  // Verifica as credenciais
  if (usuario == 'admin' && senha == '1234') {
    print('Acesso concedido');
  } else {
    print('Acesso negado');
  }
}