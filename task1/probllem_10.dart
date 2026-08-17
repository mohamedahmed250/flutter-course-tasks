// ATM Menu

import 'dart:io';

void main(){
  int balance = 1000;

  void checkBalance(){
      print("your balance = $balance");
  }

  void  withdraw(){
    print("enter amount: ");
    int amount = int.parse(stdin.readLineSync()!);
      if(amount <= 0 || amount > balance){
        print("wrong amount.");
      }else{
        balance -= amount;
        print("your balance become $balance");
      }
  }

  void deposit(){
    print("enter amount: ");
    int amount = int.parse(stdin.readLineSync()!);
    if(amount <= 0){
        print("wrong amount.");
      }else{
        balance += amount;
        print("your balance become $balance");
      }
  }

  int choice = 0;
  while(choice != 4){
    print("1.Check Balance");
    print("2.Withdraw");
    print("3.Deposit");
    print("4.Exit");
    print("enter your choice: ");
    choice = int.parse(stdin.readLineSync()!);

    switch(choice){
      case 1:
        checkBalance();
      case 2:
        withdraw();
      case 3:
        deposit();
      case 4:
        print("Exit");
    }
  }
}