import 'product.dart';

class Cart {
  List<Product> _products;
  Cart(this._products);

  void addProduct(Product product) {
    int quantityInCart = 0;

    for (Product p in _products) {
      if (p.productId == product.productId) {
        quantityInCart++;
      }
    }

    if (quantityInCart < product.availableQuantity) {
      _products.add(product);
    } else {
      print("Not enough stock available!");
    }
  }

    void removeProduct(int product_id){
    int oldLength  = _products.length;
    _products.removeWhere((product){
      return product.productId == product_id; });

    if(oldLength == _products.length){
      print("This product ID is not found");
    }
  }

  double totalPrice(){
    double price = 0;
    for(Product product in _products){
      price += product.productPrice;
    }
    return price;
  }

  List<Product> productsInCart(){
    return List.unmodifiable(_products);
  }

  void resetCart(){
    _products.clear();
  }

}