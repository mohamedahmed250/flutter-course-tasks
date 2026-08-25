abstract class Payment{
  void pay();
}

class CashPayment extends Payment{
 @override
  void pay(){
    print("pay by cach");
  }
}

class CreditCardPayment extends Payment{
 @override
  void pay() {
    print("pay by CreditCard");
  }
}

class PayPalPayment extends Payment{
  @override
  void pay() {
    print("pay by PayPal");
  }
}

void main() {
  Payment payment1 = CashPayment();
  Payment payment2 = CreditCardPayment();
  Payment payment3 = PayPalPayment();

  payment1.pay();
  payment2.pay();
  payment3.pay();
}

