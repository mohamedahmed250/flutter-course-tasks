class Employee{
  String name;
  double salary;
  String department;

  Employee(this.name, this.salary, this.department);

  void increaseSalary(int percentage){
    print(this.salary +=  (percentage/100) * this.salary);
  }
}

void main(){
  Employee employee = Employee("Mohamed", 35000, "IT");
  employee.increaseSalary(20);
}