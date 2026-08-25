import 'dart:io';
import 'cart.dart';
import 'user.dart';
import 'eCommerceSystem .dart';
import 'product.dart';
import 'customer.dart';
import 'payment.dart';
import 'cashPayment.dart';
import 'cardPayment.dart';
import 'order.dart';
void main() {
  print("╔════════════════════════════════╗");
  print("║      MINI E-COMMERCE SYSTEM    ║");
  print("╚════════════════════════════════╝");

  print("please enter your name: ");
  String userName = stdin.readLineSync()!;

  print("please enter your Email: ");
  String userEmail = stdin.readLineSync()!;

  Cart userCart = Cart([]);

  ECommerceSystem eCommerceSystem = ECommerceSystem();

  eCommerceSystem.initializeProducts();

  bool isRunning = true;

  while (isRunning) {
    print("╔══════════════════════════════╗");
    print("║        SELECT ROLE           ║");
    print("╠══════════════════════════════╣");
    print("║ 1. Customer                  ║");
    print("║ 2. Admin                     ║");
    print("║ 3. Exit                      ║");
    print("╚══════════════════════════════╝");
    print("Choose: ");

    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        print("please enter your name");
        String customerName = stdin.readLineSync()!;
        print("please enter your Email");
        String customerEmail = stdin.readLineSync()!;
        Cart cart = Cart([]);
        Customer customer = Customer(customerName, customerEmail, cart);
        eCommerceSystem.addUser(customer);
        bool isLoggedIn = true;
        while (isLoggedIn) {
          print("╔════════════════════════════════╗");
          print("║        CUSTOMER MENU           ║");
          print("╠════════════════════════════════╣");
          print("║ 1. View Products               ║");
          print("║ 2. Add Product to Cart         ║");
          print("║ 3. Remove Product from Cart    ║");
          print("║ 4. View Cart                   ║");
          print("║ 5. Checkout                    ║");
          print("║ 6. View Orders                 ║");
          print("║ 7. Logout                      ║");
          print("╚════════════════════════════════╝");
          print("Choose: ");
          int customerChoice = int.parse(stdin.readLineSync()!);
          switch (customerChoice) {
            case 1:
              eCommerceSystem.displayProducts();
            case 2:
              print("Enter Product ID to add to cart");
              int product_id = int.parse(stdin.readLineSync()!);
              Product? product = eCommerceSystem.getProductById(product_id);

              if (product != null) {
                if (product.availableQuantity > 0) {
                  customer.cart.addProduct(product);
                  print("Product added to cart successfully!");
                } else {
                  print("Product is out of stock!");
                }
              } else {
                print("product not found");
              }
            case 3:
              print("Enter Product ID to remove from cart");
              int product_id = int.parse(stdin.readLineSync()!);
              customer.cart.removeProduct(product_id);
            case 4:
              print("Your Cart:");
              List<Product> products = customer.cart.productsInCart();
              for (Product product in products) {
                print("------------------------------");
                print("Product ID: ${product.productId}");
                print("Name: ${product.productName}");
                print("Price: ${product.productPrice} EGP");
                print("------------------------------");
              }
              print("Total Price: ${customer.cart.totalPrice()} EGP");
            case 5:
              if (customer.cart
                  .productsInCart()
                  .isEmpty) {
                print("Your Cart is empty");
              } else {
                print("Your total is: ${customer.cart.totalPrice()} EGP");
                print("chose payment method:");
                print("1. cash");
                print("2. card");
                int paymentChoice = int.parse(stdin.readLineSync()!);
                Payment? payment;
                if (paymentChoice == 1) {
                  payment = CashPayment();
                } else if (paymentChoice == 2) {
                  payment = CardPayment();
                } else {
                  print("Invalid payment choice");
                }
                if (payment != null) {
                  print("Enter Order ID:");
                  int orderID = int.parse(stdin.readLineSync()!);

                  if (eCommerceSystem.orderIdExists(orderID)) {
                    print("Order ID already exists!");
                  } else {
                    payment.pay(customer.cart.totalPrice());

                    for (Product product in customer.cart.productsInCart()) {
                      product.availableQuantity--;
                    }

                    Order order = customer.placeOrder(orderID);
                    eCommerceSystem.addOrder(order);

                    customer.cart.resetCart();

                    print("Order placed successfully!");
                  }
                }
              }
            case 6:
              eCommerceSystem.displayUserOrders(customer);
            case 7:
              isLoggedIn = false;
              print("Logged out successfully!");
          }
        }
      case 2:
        bool isAdminLoggedIn = true;

        while (isAdminLoggedIn) {
          print("╔════════════════════════════════╗");
          print("║          ADMIN MENU            ║");
          print("╠════════════════════════════════╣");
          print("║ 1. View Products               ║");
          print("║ 2. Add Product                 ║");
          print("║ 3. Remove Product              ║");
          print("║ 4. View All Orders             ║");
          print("║ 5. Logout                      ║");
          print("╚════════════════════════════════╝");
          print("Choose: ");

          int adminChoice = int.parse(stdin.readLineSync()!);
          switch (adminChoice) {
            case 1:
              eCommerceSystem.displayProducts();
            case 2:
              print("please Enter product ID: ");
              int productID = int.parse(stdin.readLineSync()!);
              if (eCommerceSystem.productIdExists(productID)) {
                print("Product ID already exists!");
                break;
              }
              print("please Enter product Name: ");
              String productName = stdin.readLineSync()!;
              print("please Enter Product Price: ");
              double productPrice = double.parse(stdin.readLineSync()!);
              print("please Enter Available Quantity: ");
              int availableQuantity = int.parse(stdin.readLineSync()!);
              Product product = Product(
                  productName, productPrice, productID, availableQuantity);
              eCommerceSystem.addProduct(product);
              print("Product added successfully!");
            case 3:
              print("Please enter Product ID to remove:");
              int productID = int.parse(stdin.readLineSync()!);
              eCommerceSystem.removeProduct(productID);
              print("Product removed successfully!");
            case 4:
              eCommerceSystem.displayAllOrders();
            case 5:
              isAdminLoggedIn = false;
              print("Logged out successfully!");
          }
        }
      case 3:
        isRunning = false;
        print("Thank you for using Mini E-Commerce System. Goodbye!");
      default:
        print("Invalid choice. Please choose 1, 2, or 3.");
    }
  }
}
