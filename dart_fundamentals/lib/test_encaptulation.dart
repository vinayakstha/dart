import 'package:dart_fundamentals/encaptulation.dart';

void main(){
  Arithmetic arm = Arithmetic(1, 2);
  print(arm.add());

  arm.setFirst = 3;
  print(arm.add());
}