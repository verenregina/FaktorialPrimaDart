import 'dart:io';

int factorial(int n) {
  int result = 1;
  for (int i = 1; i <= n; i++) {
    result *= i;
  }
  return result;
}

void main() {
  print("Masukkan angka untuk faktorial: ");
  int? n = int.parse(stdin.readLineSync()!);
  print("Faktorial dari $n adalah ${factorial(n)}");
}
