import 'dart:math';

class Employee{
  String name;
  String department;
  double salary;

  Employee(this.name, this.department, this.salary);

  void calculateAnnualSalary(){
    print("your annual salary is: ${salary * 12}");
  }

  void increaseSalaryPercentage(int percentage){
    salary = salary + (salary * percentage / 100);
    print("your salary after increase is: $salary");
  }
}

void main(){
  Employee employee = Employee("mohamed", "HR", 2000);
  employee.calculateAnnualSalary();
  employee.increaseSalaryPercentage(50);
}