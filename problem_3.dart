class Car{
  String brand;
  String model;
  int speed;
  bool isRunning;
  Car(this.brand, this.model, this.speed, this.isRunning);

  void start(){
    isRunning = true;
    print("Car started");
  }

  void stop(){
    isRunning = false;
    print("Car stopped");
    speed = 0 ;
  }

  void accelerate(){
    if(isRunning){
      speed += 10;
    } else {
     print("turn on your car");
    }
  }

  void displayInfo(){
    print("Brand: $brand");
    print("Model: $model");
    print("Speed: $speed");
    print("Running: $isRunning");
  }

}

void main(){
  Car car = Car("Toyota", "Corolla", 100, true);

  car.displayInfo();
  print("--------------------------------------");
  car.start();
  car.displayInfo();
  print("--------------------------------------");

  car.accelerate();
  car.displayInfo();
  print("--------------------------------------");

  car.stop();
  car.displayInfo();
  print("--------------------------------------");

  car.accelerate();
  car.displayInfo();
  print("--------------------------------------");

  car.stop();
  car.displayInfo();

}