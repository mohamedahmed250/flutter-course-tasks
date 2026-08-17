// Sum of Even Numbers
import 'dart:io';

void main(){
  int N = int.parse(stdin.readLineSync()!);
  int sum = 0;
  for(int i = 1 ; i <= N ; i++){
      if(i%2 == 0){
        sum+=i;
      }
  }
  print(sum);
}