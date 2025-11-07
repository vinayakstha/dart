import 'dart:io';

void main() {
  print('Enter a string: ');
  String input = stdin.readLineSync()!;
  String result = checkPalindrome(str: input);

  print('The string is $result');
}

String checkPalindrome({required String str}) {
  String original = str.toLowerCase();
  String reversed = original.split('').reversed.join('');

  if (original == reversed) {
    return 'a palindrome';
  } else {
    return 'not a palindrome';
  }
}
