import 'dart:math';

abstract class Shape{
  void area();
}

class Circle extends Shape{
  int raidus;
  Circle(this.raidus);
  @override
    void area(){
    print("area of Circle = ${pi*raidus*raidus}");
  }
}

class Rectangle extends Shape{
  int width;
  int hight;
  Rectangle(this.width, this.hight);

  @override
  void area(){
    print("area of Rectangle = ${width * hight}");
  }
}

class Triangle extends Shape {
  int baseLength;
  int hight;

  Triangle(this.baseLength, this.hight);

  @override
  void area() {
    print("area of Triangle = ${(1 / 2) * baseLength * hight}");
  }
}

void main(){

  List<Shape> shapes = [
    Circle(5),
    Rectangle(10, 5),
    Triangle(8, 4),
  ];

  for (Shape shape in shapes) {
    shape.area();
  }
}