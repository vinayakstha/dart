import 'dart:io';
import 'dart:math'; 

void main() {
  stdout.write('Enter a number: ');
  int number = int.parse(stdin.readLineSync()!);

  String result = checkArmstrong(num: number);

  print('The number is $result');
}

String checkArmstrong({required int num}) {
  int original = num;
  int sum = 0;

  int digits = num.toString().length;

  while (num > 0) {
    int digit = num % 10;
    sum += pow(digit, digits).toInt(); 
    num ~/= 10;
  }

  if (sum == original) {
    return 'an Armstrong number';
  } else {
    return 'not an Armstrong number';
  }
}
