class Student{
  String name;
  int age;
  int grade;

  Student(this.name, this.age, this.grade);

  void displayInformation(){
    print(name);
    print(age);
    print(grade);
  }

  void isPassed(){
    if(grade >= 50){
      print("pass");
    }else{
      print("failed");
    }
  }
}

void main(){
  Student student = Student("mohamed", 18 , 85);
  Student student2 = Student("ali", 16 , 50);
  Student student3 = Student("ahmed", 17 , 45);

  student.displayInformation();
  student.isPassed();
  student2.displayInformation();
  student2.isPassed();
  student3.displayInformation();
  student3.isPassed();

}