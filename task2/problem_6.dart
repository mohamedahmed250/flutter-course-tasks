// Calculate Average

double calculateAverageGrades(List<int> grades){
  double sum = 0 ;
  if(grades.isEmpty){
    print("the list is empty");
    return 0;
  }
  for(int grade in grades){
    sum+=grade;
  }
  
  return sum / grades.length;
}

void main(){
  print(calculateAverageGrades([50,40,60,80,20,45,70]).toStringAsFixed(3));
  print(calculateAverageGrades([]));

}