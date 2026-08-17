import 'dart:io';

class Student {
  String name;
  int age;
  String grade;

  Student(this.name , this.age , this.grade);
}

void main(){

  Student student_1 = Student("mohamed", 18 , "A+");
  Student student_2 = Student("Ahmed", 20 , "B-");
  Student student_3 = Student("ali", 22 , "C");

  print("${student_1.name} ${student_1.age} ${student_1.grade}");
  print("${student_2.name} ${student_2.age} ${student_2.grade}");
  print("${student_3.name} ${student_3.age} ${student_3.grade}");

}