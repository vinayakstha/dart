void main(){
  int result = sum(num: 100);
  print(result);
}

int sum({required int num}){
  int result = 0;
  for(int i = 0; i < num; i+=2){
    result = result + i;
  }
  return result;
}