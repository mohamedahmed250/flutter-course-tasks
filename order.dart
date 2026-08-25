import 'user.dart';
import 'product.dart';

class Order {
  int _orderId;
  User _user;
  List<Product> _products;
  double _totalPrice;
  String _status;

  Order(this._orderId, this._user, this._products, this._totalPrice, this._status);

  User get user => _user;
  int get orderId => _orderId;

  void displayOrderDetails() {
    print("======== Order Details ========");
    print("Order ID: $_orderId");
    print("Customer: ${_user.name}");

    print("Products:");

    for (Product product in _products) {
      print("- ${product.productName} - ${product.productPrice} EGP");
    }

    print("Total Price: $_totalPrice EGP");
    print("Status: $_status");
  }


}