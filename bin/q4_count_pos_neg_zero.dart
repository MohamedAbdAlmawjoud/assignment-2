import 'dart:io';

void main() {
  print('How many Number you want to check ?');
  int? count = int.tryParse(stdin.readLineSync() ?? '');

  if (count == null || count < 1) {
    print('Please enter a positive integer.');
    return;
  }

  print('Enter $count numbers');

  int positive = 0;
  int negative = 0;
  int zeros = 0;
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

      if (number > 0) {
        positive++;
      } else if (number < 0) {
        negative++;
      } else {
        zeros++;
      }
      read++;
    }
  }

  print('');
  print('You Entered $positive positive numbers And $negative negative and $zeros Zero');
}
