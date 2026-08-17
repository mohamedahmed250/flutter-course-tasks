// Search for a Student
bool searchStudent(List<String> studentNames , String nameOfStudent){
  for(String name in studentNames){
    if(name == nameOfStudent){
      return true;
    }
  }

  return false;
}

void main(){
  print(searchStudent(["Ahmed", "Ali", "Sara"],"Ali"));
  print(searchStudent(["Ahmed", "Ali", "Sara"], "Omar"));

}