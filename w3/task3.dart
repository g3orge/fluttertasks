void main() async {
  final Stream<int> stream = Stream.periodic(Duration(seconds: 1), (int count) => count + 1);

  final Stream<int> result = stream
      .where((int n) => n % 2 == 0)
      .map((int n) => n * 2)
      .take(5);

  await for (final int value in result) {
    print(value);
  }
}
