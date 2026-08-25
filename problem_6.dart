class Product{
  String name;
  double price;
  int quantity;

  Product(this.name, this.price, this.quantity);
}

class ShoppingCart{
  List<Product> cart;
  ShoppingCart(this.cart);

  void addProduct(Product product){
    cart.add(product);
  }

  void removeProduct(Product product){
    cart.remove(product);
  }

  void calculateTotalPrice(){
    double totalPrice = 0;
    for(Product product in cart){
      totalPrice += product.price * product.quantity;
    }
    print(totalPrice);
  }

  void displayCart(){
    for(Product product in cart){
      print(product.price);
      print(product.name);
      print(product.quantity);
    }
  }
}

void main() {

  Product product1 = Product("Laptop", 20000, 2);
  Product product2 = Product("Mouse", 500, 3);
  Product product3 = Product("Keyboard", 1000, 1);

  ShoppingCart cart = ShoppingCart([]);

  cart.addProduct(product1);
  cart.addProduct(product2);
  cart.addProduct(product3);

  print("----- Cart -----");
  cart.displayCart();
  print("----- Total Price -----");
  cart.calculateTotalPrice();
  print("----- After Removing Mouse -----");
  cart.removeProduct(product2);

  cart.displayCart();

  print("----- New Total Price -----");
  cart.calculateTotalPrice();
}