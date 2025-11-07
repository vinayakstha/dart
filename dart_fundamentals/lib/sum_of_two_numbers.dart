void main(){
  int num1 = 2;
  int num2 = 3;

  int result = add(num1, num2, 1);
  print('the sum is $result');

  int result1 = multiply(num1, num2, 2);
  print('the product is $result1');
}

int add(int first, int second, [int third = 0, int fourth = 0, int fifth = 0]){ // optional parameters
  return first + second + third + fourth + fifth;
}

int multiply(int first, int second, [int third = 1, int fourth = 1, int fifth = 1]){
  return first * second * third * fourth * fifth;
}