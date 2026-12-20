import 'dart:io';

void main() {
  int? input = int.tryParse(stdin.readLineSync() ?? '');

  if (input == null) {
    print('Please enter a valid integer.');
    return;
  }

  bool isNegative = input < 0;
  int number = input.abs();
  int reversed = 0;

  while (number > 0) {
    int digit = number % 10;
    reversed = reversed * 10 + digit; 
    number = number ~/ 10; 
  }

  print(isNegative ? -reversed : reversed);
}
