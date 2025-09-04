void main() {
  double renda = 65000;
  double saldo = 120000;

  if (renda > 60000 && saldo > 100000) {
    print("exclusive");
  } else if (renda > 30000) {
    print("select");
  } else if (renda > 5000) {
    print("vangogh");
  } else if (renda > 1400) {
    print("varejo");
  } else {
    print("nenhuma categoria");
  }
}
