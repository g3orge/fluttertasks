void main() {
  divideNumbers(4, 2)
      .then((double result) => print('res: $result'))
      .catchError((Object e) => print('err: $e'));

  divideNumbers(4, 0)
      .then((double result) => print('res: $result'))
      .catchError((Object e) => print('err: $e'));
}

Future<double> divideNumbers(int a, int b) async {
  if (b == 0) {
    throw Exception('Деление на ноль');
  }
  return a / b;
}
