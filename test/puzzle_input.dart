import 'dart:io';

Future<List<T>> readPuzzle<T>(String f, T Function(String) parse) async =>
    (await File(f).readAsLines()).map(parse).toList();

Future<List<String>> readPuzzleLines(String f) => readPuzzle(f, (s) => s);
