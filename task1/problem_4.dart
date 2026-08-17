// Reverse a Number
import 'dart:io';

void main(){
  int number = int.parse(stdin.readLineSync()!); // 12345
  int reversNumber = 0;
  while(number != 0){
    int lastDigit =  number%10; // 5
    number = number~/10; // 1234
    reversNumber = (reversNumber*10) + lastDigit ;
                 // 5*10 = 50  + // 50 + 4 = 54
  }
  print(reversNumber);
}

