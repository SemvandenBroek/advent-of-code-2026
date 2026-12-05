import 'dart:io';

import 'package:advent_of_code_2026/day02.dart';

void main() async {
  final line = await File('inputs/day02.txt').readAsString();

  print(calculatePart2(line));
}
