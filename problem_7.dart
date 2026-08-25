class Animal{
  String name;
  int age;

  Animal(this.name, this.age);
}

class Dog extends Animal{
  Dog(super.name, super.age);

  void makeSound(){
    print("dog sound HOOOOO");
  }
}

class Cat extends Animal{
 Cat(super.name, super.age);
 void makeSound(){
   print("cat sound mawwww");
 }
}

class Bird extends Animal{
  Bird(super.name, super.age);
  void makeSound(){
    print("bird sound sooooo");
  }
}

void main() {
  Dog dog = Dog("roto", 3);
  Cat cat = Cat("Lolo", 2);
  Bird bird = Bird("soso", 1);

  print("${dog.name} | ${dog.age}");
  dog.makeSound();

  print("${cat.name} | ${cat.age}");
  cat.makeSound();

  print("${bird.name} | ${bird.age}");
  bird.makeSound();
}