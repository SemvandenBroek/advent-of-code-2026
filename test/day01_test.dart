import 'package:advent_of_code_2026/day01.dart';
import 'package:test/test.dart';

import 'puzzle_input.dart';

final List<int> _testInput = List.from([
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

void main() {
  group('part1', () {
    test('testInput', () {
      expect(calculatePart1(_testInput), 186276);
    });

    test('actualInput', () async {
      final lines = await readPuzzleLines('inputs/day01.txt');
      final numberLines = lines.map((line) => int.parse(line)).toList();

      expect(calculatePart1(numberLines), 273992372);
    });
  });

  group('part2', () {
    test('testInput', () {
      expect(calculatePart2(_testInput), 193050);
    });

    test('actualInput', () async {
      final lines = await readPuzzleLines('inputs/day01.txt');
      final numberLines = lines.map((line) => int.parse(line)).toList();

      expect(calculatePart2(numberLines), 100606968);
    });
  });
}
