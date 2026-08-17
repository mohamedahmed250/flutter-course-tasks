// Filter Passed Grades
List<int> filterPassedGrades(List<int> grades){
  List<int> passedGrades= [];
  for(int grade in grades){
    if(grade >= 50){
      passedGrades.add(grade);
    }
  }

  if(passedGrades.isEmpty){
    print("all grades are under 50");
  }
  return passedGrades;
}

void main(){
  print(filterPassedGrades([20,55,50,100,80,90]));
  print(filterPassedGrades([20,18,50,77]));
  print(filterPassedGrades([20,40,49,30]));


}