// Student Management Challenge
List<String> studentNames = ["Ahmed", "Sara", "Ali", "Mona", "Omar", "Youssef" , "Khaled" , "Nour"];
Map<String,int> studentGrades= {
    "Ahmed" : 82 ,
    "Sara" : 95 ,
    "Ali" : 61,
    "Mona" : 74,
    "Omar" : 48,
    "Youssef" : 88 ,
    "Khaled": 42,
    "Nour": 35
};

void printAllStudents(){
  for(String name in studentNames){
    print(name);
  }
}

void findPassedStudents(Map<String,int> studentsGrades){
  for(var grades in studentsGrades.entries){
    if(grades.value >= 50){
      print(grades.key);
    }
  }
}

void highestGrade(Map<String,int> studentsGrades){
  int max = 0 ;
  String nameOfHighest = "";
  for(var grades in studentsGrades.entries){
    if(grades.value >= max){
      max = grades.value;
      nameOfHighest = grades.key;
    }
  }
  print("$nameOfHighest : $max");
}

 void calculateAverageGrades(Map<String,int> studentsGrades){
  double sum = 0 ;
  if(studentsGrades.isEmpty){
    print("the list is empty");
    return;
  }
  for(var grade in studentsGrades.values){
    sum += grade;
  }
  print(sum / studentsGrades.length) ;
}

void main(){
  printAllStudents();
  print("---------------------------------------------------------------------");
  findPassedStudents(studentGrades);
  print("---------------------------------------------------------------------");
  highestGrade(studentGrades);
  print("---------------------------------------------------------------------");
  calculateAverageGrades(studentGrades);
}














