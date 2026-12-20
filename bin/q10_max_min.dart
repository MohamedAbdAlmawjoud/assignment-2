import 'dart:io';

void main() {
  print('How many numbers?');
  int? count = int.tryParse(stdin.readLineSync() ?? '');

  if (count == null || count < 1) {
    print('Please enter a positive integer.');
    return;
  }

  print('Enter $count numbers:');

  int? max;
  int? min;
  int read = 0;

  while (read < count) {
    String line = stdin.readLineSync() ?? '';
    List<String> parts =
        line.split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();

    if (parts.isEmpty) {
      continue;
    }

    for (String part in parts) {
      if (read == count) break;

      int? number = int.tryParse(part);
      if (number == null) {
        print('"$part" is not a valid number, skipped.');
        continue;
      }

      if (max == null || min == null) {
        max = number;
        min = number;
      } else {
        if (number > max) max = number;
        if (number < min) min = number;
      }
      read++;
    }
  }

  print('');
  print('Max number is $max');
  print('Min number is $min');
}
