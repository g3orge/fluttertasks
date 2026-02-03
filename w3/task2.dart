void main() async {
  final List<String> results =  await loadFromAllSources();
  
  for (int i = 0; i < results.length; i++) {
    print('source ${i + 1}: ${results[i]}');
  }
}

Future<List<String>> loadFromAllSources() {
  final List<Future<String>> futures = [
    loadFromSource(1, 1000),
    loadFromSource(2, 200),
    loadFromSource(3, 2000),
    loadFromSource(4, 400),
    loadFromSource(5, 500),
  ];

  return Future.wait(futures);
}

Future<String> loadFromSource(int i, int ms) async {
  await Future.delayed(Duration(milliseconds: ms));

  return 'string $i';
}
