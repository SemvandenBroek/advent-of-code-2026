import 'dart:io';

import 'package:advent_of_code_2026/day03.dart';
import 'package:test/test.dart';

void main() {
  group('part1', () {
    // Single square
    test('exampleInput1 should have 1 square', () {
      const input = """
        #...#
        .....
        .....
        .....
        #...#
      """;

      expect(calculatePart1(input), 1);
    });

    test('exampleInput2 should have 1 square', () {
      const input = """
          .#..#
          .....
          .....
          .#..#
          .....
        """;

      expect(calculatePart1(input), 1);
    });

    test('exampleInput3 should have 1 square', () {
      const input = """
          .....
          .....
          .##..
          .##..
          .....
        """;

      expect(calculatePart1(input), 1);
    });

    test('exampleInput4 should have 1 square', () {
      const input = """
          #.###
          .##.#
          ##.##
          .#.#.
          .##.#
        """;

      expect(calculatePart1(input), 1);
    });

    // Two squares
    test('exampleInput5 should have 2 squares', () {
      const input = """
          #.###
          .##.#
          ##.##
          .#.#.
          .##.#
        """;

      expect(calculatePart1(input), 2);
    });

    test('exampleInput6 should have 2 squares', () {
      const input = """
          #...#
          .....
          ..#.#
          .....
          #.#.#
        """;

      expect(calculatePart1(input), 2);
    });

    test('exampleInput7 should have 2 squares', () {
      const input = """
        #...#..
        .......
        ..#...#
        .......
        #...#..
        .......
        ..#...#
      """;

      expect(calculatePart1(input), 2);
    });

    test('exampleInput8 should have 2 squares', () {
      const input = """
          .##..
          .##.#
          .....
          #.##.
          ..##.
        """;

      expect(calculatePart1(input), 2);
    });

    // Five squares
    test('exampleInput9 should have 5 squares', () {
      const input = """
        #.#.#
        .....
        #.#.#
        .....
        #.#.#
        """;

      expect(calculatePart1(input), 5);
    });

    // Thirty squares
    test('exampleInput10 should have 30 squares', () {
      const input = """
        #####
        #####
        #####
        #####
        #####
        """;

      expect(calculatePart1(input), 30);
    });

    test('actualInput', () async {
      final line = await File('inputs/day03.txt').readAsString();

      expect(calculatePart1(line), 0);
    });
  });
}
