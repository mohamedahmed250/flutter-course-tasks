import 'dart:io';

void main() {
  int number = int.parse(stdin.readLineSync()!);
  int counter = 0;

  if (number <= 1) {
    print("not prime");
  } else {
    for (int i = 2 ; i < number ; i++) {
      if (number % i == 0) {
        counter++;
      }
    }
    if (counter == 0) {
      print("prime");
    } else {
      print("not prime");
    }
  }
}