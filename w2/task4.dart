void main() {
  final duck = Duck();
  final peng = Penguin();

  duck.fly();
  duck.swim();
  duck.walk();

  peng.swim();
  peng.walk();
}

abstract class Flyable {
  void fly();
}

abstract class Swimmable {
  void swim();
}

abstract class Walkable {
  void walk();
}

class Duck implements Flyable, Swimmable, Walkable{
  @override
  void fly() {
    print('duck fly');
  }

  @override
  void swim() {
    print('duck swim');
  }

  @override
  void walk() {
    print('duck walk');
  }
}

class Penguin implements Swimmable, Walkable {
  @override
  void swim() {
    // TODO: implement swim
    print('penguin swim');
  }

  @override
  void walk() {
    // TODO: implement walk
    print('penguin walk');
  }
  
}