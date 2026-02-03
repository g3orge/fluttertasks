import 'dart:convert';
import 'dart:isolate';
import 'dart:io';

const String path = '../w3/city.list.json';

Future<void> main() async {
  final jsonCities = await Isolate.run(_readAndParseJson);

  print(jsonCities);
}

Future<List<Map<String, dynamic>>> _readAndParseJson() async {
  final String fileData = await File(path).readAsString();
  final List<dynamic> jsonData = jsonDecode(fileData);
  final List<Map<String, dynamic>> data = jsonData.cast<Map<String, dynamic>>();
  return data;
}