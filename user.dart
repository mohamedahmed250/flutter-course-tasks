import 'dart:math';

import 'cart.dart';
import 'order.dart';

class User {
  String _userName;
  String _email;
  Cart _cart;

  User(this._userName, this._email, this._cart);

  String get name => _userName;
  set name(String name) => _userName = name;

  String get email => _email;
  set email(String email) => _email = email;

  Cart get cart => _cart;
  set cart(Cart cart) => _cart = cart;

  Order placeOrder(int order_id){
    return Order(order_id, this, cart.productsInCart(), cart.totalPrice(), "pending");
  }

}