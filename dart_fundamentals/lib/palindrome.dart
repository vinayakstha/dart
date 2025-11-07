import 'dart:io';
void main() {
  print('Enter a number: ');
  int number = int.parse(stdin.readLineSync()!);

  String result = checkPalindrome(num: number);

  print('The number is $result');
}

String checkPalindrome({required int num}) {
  int original = num;
  int reversed = 0;

  while (num > 0) {
    int digit = num % 10;    
    reversed = reversed * 10 + digit; 
    num ~/= 10;              
  }

  if (original == reversed) {
    return 'a palindrome';
  } else {
    return 'not a palindrome';
  }
}