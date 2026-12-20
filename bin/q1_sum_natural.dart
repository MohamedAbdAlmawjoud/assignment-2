import 'dart:io';


void main() {
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n < 1) {
    print('Please enter a positive integer.');
    return;
  }

  int sum = 0;
  List<int> numbers = [];

  for (int i = 1; i <= n; i++) {
    numbers.add(i);
    sum += i;
  }

  print('The natural numbers are: ${numbers.join(' ')}');
  print('The Sum of Natural Number upto $n terms : $sum');
}
