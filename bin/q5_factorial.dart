import 'dart:io';

void main() {
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null) {
    print('Please enter a valid integer.');
    return;
  }

  if (n < 0) {
    print('Factorial is not defined for negative numbers.');
    return;
  }

  BigInt result = BigInt.one;

  for (int i = 2; i <= n; i++) {
    result *= BigInt.from(i);
  }

  print(result);
}
