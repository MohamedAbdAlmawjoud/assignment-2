import 'dart:io';

void main() {
  stdout.write('Enter base: ');
  int? base = int.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Enter exponent: ');
  int? exponent = int.tryParse(stdin.readLineSync() ?? '');

  if (base == null || exponent == null) {
    print('Please enter valid integers.');
    return;
  }

  int times = exponent.abs();
  int result = 1;

  for (int i = 1; i <= times; i++) {
    result *= base;
  }

  if (exponent < 0) {
    if (base == 0) {
      print('Zero cannot be raised to a negative exponent.');
    } else {
      print(1 / result); 
    }
  } else {
    print(result);
  }
}
