import 'dart:io';

void main() {
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null) {
    print('Please enter a valid integer.');
    return;
  }

  bool isPrime = n >= 2;

  for (int i = 2; i * i <= n; i++) {
    if (n % i == 0) {
      isPrime = false;
      break;
    }
  }

  print(isPrime ? 'yes' : 'no');
}
