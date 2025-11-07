import 'dart:io';

void main(){
  print('Enter a number: ');
  int number = int.parse(stdin.readLineSync()!);
  String result = check(num: number);
  print('The number is $result');
}

String check({required int num}){
  if(num == 0){
    return 'zero';
  }
  else if (num % 2 == 0){
    return 'even';
  }else{
    return 'odd';
  }
}