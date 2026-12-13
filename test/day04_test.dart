import 'dart:io';

import 'package:advent_of_code_2026/day04.dart';
import 'package:test/test.dart';

void main() {
  group('part1', () {
    test('exampleInput1', () {
      expect(calculatePart1("rgbrgbrgbr"), 3);
    });

    test('exampleInput2', () {
      expect(calculatePart1("?rv"), 2);
    });

    test('exampleInput3', () {
      expect(calculatePart1("o??v???y"), 5);
    });

    test('exampleInput4', () {
      expect(calculatePart1("??bg?v??"), 4);
    });

    test('exampleInput5', () {
      expect(calculatePart1("??b?????"), 1);
    });

    test('exampleInput6', () {
      expect(calculatePart1("???"), 1);
    });

    test('exampleInput', () {
      const input = """
        rgbrgbrgbr
        ?rv
        o??v???y
        ??bg?v??
        ??b?????
        ???
      """;

      expect(calculatePart1(input), 16);
    });

    test('ownInput1', () {
      expect(calculatePart1('rg'), 2);
    });

    test('ownInput2', () {
      expect(calculatePart1('rrg'), 3);
    });

    test('ownInput3', () {
      expect(calculatePart1('?rr?g?'), 4);
    });

    test('actualInput', () async {
      final line = await File('inputs/day04.txt').readAsString();

      // Failed prompts in AdventOfCode:
      expect(calculatePart1(line), greaterThan(7430));
      expect(calculatePart1(line), greaterThan(7728));
      expect(calculatePart1(line), greaterThan(7802));

      // Actual result
      expect(calculatePart1(line), 8048);
    });
  });

  group('part2', () {
    test('exampleInput1', () {
      const input = """
        rro??
        ?g
        ?g???
        ??r?????
        ??g?
        ??
        yy?v?o
        ???v
        b?g??
        ?y??v?or
        ????r?o
        ??
        ?????
        ?r??v?r
      """;

      expect(calculatePart2(input), 16);
    });

    test('actualInput', () async {
      final line = await File('inputs/day04.txt').readAsString();

      // Actual result
      expect(calculatePart2(line), 1846);
    });
  });
}
