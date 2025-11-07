abstract class Shape{
  double area();
  String displayShape();
  void playVideo(){}
}

class Circle extends Shape{
  double r;

  Circle(this.r);
  @override
  double area(){
    return 3.14 * r * r;
  }
  
  @override
  String displayShape() {
    return "Circle";
  }
}

void main(){
  Circle c = Circle(12);
  print(c.area());
  print(c.displayShape());
}