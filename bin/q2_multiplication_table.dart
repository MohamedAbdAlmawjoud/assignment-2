import 'dart:io';

void main() {
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null) {
    print('Please enter a valid integer.');
    return;
  }

  for (int i = 1; i <= 10; i++) {
    print('$n x $i = ${n * i}');
  }
}
