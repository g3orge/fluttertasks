void main() {
  final String name = "oleg@mail.ru";

  print('${name.capitalize()} email ? ${name.isEmail()}    ${name.reverse()}');
}

extension Ext on String {
  String capitalize() {
    return this.toUpperCase();
  }

  bool isEmail() {
    return this.contains('@');
  }

  String reverse () {
    return this.split('').reversed.join();
  }
}