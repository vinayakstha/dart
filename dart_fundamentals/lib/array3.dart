import 'dart:math';
void main(){
  Random r = Random();
  List<int> arr = [];

  for(int i = 0; i < 10; i++){
    arr.add(r.nextInt(100));
  }
  print(findHighest(arr: arr));
}

int findHighest({required List<int> arr}){
  arr.sort();
  print(arr);
  return arr[arr.length-1];
}