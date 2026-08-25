import 'user.dart';
import 'product.dart';
import 'order.dart';

class ECommerceSystem {
  List<User> _users = [];
  List<Product> _products = [];
  List<Order> _orders = [];

  ECommerceSystem();

  void addProduct(Product product){
    _products.add(product);
  }

  void addUser(User user){
    _users.add(user);
  }

  void addOrder(Order order){
    _orders.add(order);
  }

  void displayProducts(){
    print("======== Our Products =========");
    for(Product product in _products){
      print("ID: ${product.productId}");
      print("Name: ${product.productName}");
      print("Available Quantity: ${product.availableQuantity}");
      print("Price: ${product.productPrice}");
      print("-------------------------------------");
    }
  }

  void displayUserOrders(User user) {
    bool found = false;

    for (Order order in _orders) {
      if (order.user == user) {
        order.displayOrderDetails();
        print("-------------------------------------");
        found = true;
      }
    }

    if (!found) {
      print("You don't have any orders yet.");
    }
  }

  void displayAllOrders() {
    if (_orders.isEmpty) {
      print("There are no orders yet.");
      return;
    }

    print("======== All Orders ========");

    for (Order order in _orders) {
      order.displayOrderDetails();
      print("-------------------------------------");
    }
  }

  void removeProduct(int product_id){
    int oldLength = _products.length;
    _products.removeWhere((product) {
      return product.productId == product_id;
    });

    if(oldLength == _products.length){
      print("This product ID is not found");
    }
  }

  void initializeProducts(){
    Product product1 =  Product("iPhone 15", 45000, 1, 10);
    Product product2 =  Product("Samsung S24", 35000, 2, 15);
    Product product3 =  Product("AirPods Pro", 12000, 3, 20);
    Product product4 =  Product("MacBook Air", 60000, 4, 5);

    addProduct(product1);
    addProduct(product2);
    addProduct(product3);
    addProduct(product4);

  }

  Product? getProductById(int productId){
    for(Product product in _products){
      if(product.productId == productId){
        return product;
      }
    }
    return null;
  }

  bool productIdExists(int productId) {
    for (Product product in _products) {
      if (product.productId == productId) {
        return true;
      }
    }
    return false;
  }

  bool orderIdExists(int orderId) {
    for (Order order in _orders) {
      if (order.orderId == orderId) {
        return true;
      }
    }
    return false;
  }


}