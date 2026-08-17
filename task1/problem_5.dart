// Count Digits

import 'dart:io';

void main(){
  int number = int.parse(stdin.readLineSync()!);
  String digits =  number.abs().toString();
  // abs() => convert number from - to +
  print(digits.length);
}