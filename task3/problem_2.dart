class Car{
    String brand;
    String model;
    int year;

    Car(this.brand , this.model , this.year);

    void displayInfo(){
      print("${this.brand} ${this.model} ${this.year}");
    }
}

void main(){
  Car car_1 = Car( "Hyundai","elantraAD", 2026);
  car_1.displayInfo();
  Car car_2 = Car( "Kia","sportag", 2022);
  car_2.displayInfo();

}