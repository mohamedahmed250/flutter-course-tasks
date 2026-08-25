import 'user.dart';
import 'order.dart';
import 'product.dart';
class Admin extends User{
  List<Product> _products;
  Admin(this._products, super.userName, super.email, super.cart);

  void addProduct(Product product){
    _products.add(product);
  }


}