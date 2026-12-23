class Animal {
  String name;
  int age;
  Animal(this.name, this.age);
  void eat() => print("The $name is Eating");
  void makeSound() => print("Animal Sound");
}

class Cat extends Animal {
  Cat(super.name, super.age );

  @override
  void makeSound() => print("MewMewww !");
}

class Dog extends Animal {
  Dog(super.name, super.age);
  @override
  void makeSound() {
    print("Wooof Woof");
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);
  @override
  void makeSound() {
    print("Tweet Tweet");
  }
}

void main() {
  Cat myCat = Cat("Lucy", 22);
  myCat.eat();
  myCat.makeSound();
  Dog myDog = Dog("lizy", 10);
  myDog.eat();
  myDog.makeSound();
  Bird myBird = Bird("koky", 12);
  myBird.eat();
  myBird.makeSound();
}
