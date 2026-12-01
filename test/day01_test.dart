import 'dart:convert';
import 'dart:io';

import 'package:advent_of_code_2026/day01.dart';
import 'package:test/test.dart';

import 'puzzle_input.dart';

void main() {
  test('testInput', () {
    final List<int> input = List.from([
      57,
      57,
      55,
      57,
      76,
      78,
      57,
      45,
      43,
      78,
      43,
      76,
      43,
      78,
      57,
      45,
      57,
      76,
      43,
      43,
      76,
    ]);

    expect(calculate(input), 186276);
  });

  test('actualInput', () async {
    final lines = await readPuzzleLines('inputs/day01.txt');
    final numberLines = lines.map((line) => int.parse(line)).toList();

    expect(calculate(numberLines), 273992372);
  });
}
