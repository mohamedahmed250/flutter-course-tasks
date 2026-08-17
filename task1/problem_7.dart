// Number Guessing Game

import 'dart:io';

void main(){
  int? guessNumber = int.parse(stdin.readLineSync()!);
  int secretNumber = 15;
  int attempts = 1 ;

  while(secretNumber != guessNumber){
      print("again, not the secretNumber");
      guessNumber = int.parse(stdin.readLineSync()!);
      attempts++;
  }
  print(attempts);
}