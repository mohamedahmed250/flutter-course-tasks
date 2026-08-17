// Find Passed Students

void findPassedStudents(Map<String,int> studentsGrades){
  for(var grades in studentsGrades.entries){
      if(grades.value >= 70){
        print(grades.key);
      }
  }
}

void main(){
  findPassedStudents({"Ahmed": 80,
    "Ali": 60,
    "Sara": 95,
    "Omar": 70,
    "Mona": 68,
    "Youssef": 73,
    "Nour": 49,
    "Hassan": 100,
    "Aya": 70,
    "Khaled": 55,
    "Mariam": 88,
    "Mostafa": 69,});

  findPassedStudents({
    "Mahmoud": 65,
    "Salma": 91,
    "Ibrahim": 70,
    "Laila": 43,
    "Karim": 78,
    "Hana": 69,
    "Adam": 100,
    "Farah": 52,
    "Ziad": 84,
    "Malak": 70,
    "Tamer": 35,
    "Reem": 76,
  });
}