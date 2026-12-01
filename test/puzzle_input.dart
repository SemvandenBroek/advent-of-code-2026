import 'dart:convert';
import 'dart:io';

Future<List<String>> readPuzzleLines(String filename) {
  final puzzleInput = File(filename);

  Stream<String> lines = puzzleInput
      .openRead()
      .transform(utf8.decoder)
      .transform(LineSplitter());

  return lines.toList();
}
