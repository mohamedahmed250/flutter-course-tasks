import 'payment.dart';

class CashPayment extends Payment{
  @override
  void pay(double amount) {
    print("Payment made in cash: $amount");
  }
}