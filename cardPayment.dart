import 'payment.dart';
class CardPayment extends Payment{
  @override
  void pay(double amount) {
    print("Payment made in card: $amount");
  }
  
}