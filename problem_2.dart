class BankAccount{
  String ownerName;
  int accountNumber;
  int balance;


  BankAccount(this.ownerName, this.accountNumber, this.balance);

  void displayBalance(){
    print("your balance: $balance");
  }

  void deposit(int amount){
    if(amount <= 0){
      print("Enter valid amount to deposit");
      return;
    }else{
      this.balance += amount;
    }
    print(this.balance);
  }

  void withdraw(int amount){
    if(amount <= 0){
      print("Enter valid amount to withdraw");
      return;
    }else if(amount > this.balance){
      print("Enter valid amount to withdraw");
      return;
    }else{
      this.balance -= amount;
    }
    print(this.balance);
  }
}


void main(){
  BankAccount account = BankAccount("mohmaed" , 518191981589 ,10000);
  account.displayBalance();

  account.deposit(0);
  account.deposit(-1500);
  account.deposit(10000);
  print("-----------------------------------------------");
  account.withdraw(0);
  account.withdraw(-4000);
  account.withdraw(5000000);
  account.withdraw(15000);

}