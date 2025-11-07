import 'dart:io';
void main(){
  print('Enter a year: ');
  int year = int.parse(stdin.readLineSync()!);

  if(isLeapYear(year: year)){
    print('The year $year is a leap year');
  }else{
    print('The year $year is not a leap year');
  }
}

bool isLeapYear({required int year}){
  return (year % 4 == 0 && year % 100 != 0)||(year % 400 == 0);
}