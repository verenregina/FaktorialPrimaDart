import 'dart:io';
import 'dart:math';

int factorial(int n) {
  int result = 1;
  for (int i = 1; i <= n; i++) {
    result *= i;
  }
  return result;
}

bool isPrime(int n) {
  if (n < 2) return false;
  for (int i = 2; i <= n ~/ 2; i++) {
    if (n % i == 0) return false;
  }
  return true;
}

void game() {
  Random rand = Random();
  int number = rand.nextInt(10) + 1;
  int guess;
  do {
    print("Tebak angka (1-10): ");
    guess = int.parse(stdin.readLineSync()!);
    if (guess < number) {
      print("Terlalu kecil!");
    } else if (guess > number) {
      print("Terlalu besar!");
    }
  } while (guess != number);
  print("Selamat! Angka yang benar adalah $number");
}

void main() {
  while (true) {
    print("\n=== Dart Math Program ===");
    print("1. Hitung Faktorial");
    print("2. Cek Bilangan Prima");
    print("3. Game Tebak Angka");
    print("0. Keluar");

    stdout.write("Pilih menu: ");
    int choice = int.parse(stdin.readLineSync()!);

    if (choice == 0) break;

    switch (choice) {
      case 1:
        stdout.write("Masukkan angka: ");
        int n = int.parse(stdin.readLineSync()!);
        print("Faktorial dari $n = ${factorial(n)}");
        break;
      case 2:
        stdout.write("Masukkan angka: ");
        int n = int.parse(stdin.readLineSync()!);
        print(isPrime(n) ? "$n adalah bilangan prima" : "$n bukan bilangan prima");
        break;
      case 3:
        game();
        break;
      default:
        print("Menu tidak valid!");
    }
  }
}
