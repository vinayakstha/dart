import 'dart:math';
void main(){
  Random r = Random();
  List<int> arr = [];

  for(int i = 0; i < 10; i++){
    arr.add(r.nextInt(100));
  }
  int sum = sumOfArray(arr: arr);
  print(sum);
}

int sumOfArray({required List<int> arr}){
  int sum = 0;
  for(int i in arr){
    sum += i;
  }
  return sum;
}