import 'dart:io';

void main() {
  stdout.write('Enter a character: ');
  String input = stdin.readLineSync()!;

  String result = checkVowel(char: input);

  print('The character is $result');
}

String checkVowel({required String char}) {
  char = char.toLowerCase();

  switch (char) {
    case 'a':
    case 'e':
    case 'i':
    case 'o':
    case 'u':
      return 'a vowel';
    default:
      return 'not a vowel';
  }
}
