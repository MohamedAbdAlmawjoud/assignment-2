import 'dart:io';

void main() {
  int? n = int.tryParse(stdin.readLineSync() ?? '');

  if (n == null || n < 1) {
    print('Please enter a positive integer.');
    return;
  }

  int sum = 0;
  List<int> odds = [];

  for (int i = 1; i <= n; i++) {
    int odd = 2 * i - 1;
    odds.add(odd);
    sum += odd;
  }

  print('The odd numbers are: ${odds.join(' ')}');
  print('The Sum of odd Natural Numbers upto $n terms: $sum');
}
