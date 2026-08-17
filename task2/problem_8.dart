// Calculate Product Total

double calculateTotalPrice(Map<String,double> productPrice){
  double totalPrice = 0;
  for(double price in productPrice.values){
    totalPrice += price;
  }
  return totalPrice;
}

void main(){
  print("total price is: ${calculateTotalPrice({
  "Laptop": 25000.0,
      "Mouse": 350.0,
      "Keyboard": 800.0,
      "Headphones": 1200.0,
      "USB Cable": 150.0,
      })}");

  print("total price is: ${calculateTotalPrice({
    "Milk": 42.5,
    "Bread": 18.0,
    "Cheese": 95.75,
    "Juice": 30.5,
    "Chocolate": 27.25,
    "Water": 10.0,
  })}");

}

