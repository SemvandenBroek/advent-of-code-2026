import 'dart:io';

import 'package:advent_of_code_2026/day03.dart';

void main() async {
  final line = await File('inputs/day03.txt').readAsString();

  print(calculatePart2(line));
}
