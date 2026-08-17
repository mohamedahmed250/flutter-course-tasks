//Grade Evaluation

import 'dart:io';

void main(){
  int score = int.parse(stdin.readLineSync()!);
  if(score < 0 || score > 100){
    print("Invalid score.");
  }else if(score >= 90 && score<= 100){
    print("A");
  }else if(score >= 80 && score<= 89){
    print("B");
  }else if(score >= 70 && score<= 79){
    print("C");
  }else if(score >= 60 && score<= 69){
    print("D");
  }else if(score < 60){
    print("F");
  }
}