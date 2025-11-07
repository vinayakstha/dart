import 'dart:io';
void main(){
  print('enter your weight and height: ');
  int w = int.parse(stdin.readLineSync()!);
  int h = int.parse(stdin.readLineSync()!);

  double result = bmiCalculate(weight: w, height: h);

  print('Your bmi is $result');
}

double bmiCalculate({required int weight, required int height}){
  double result = weight / (height * height);
  return result;
}