import 'dart:io';

import 'package:advent_of_code_2026/day02.dart';
import 'package:test/test.dart';

void main() {
  group('Waypoint', () {
    test('waypoint red should be 1 distance away from orange', () {
      expect(Waypoint.red.getDistanceToNext(Waypoint.orange), 1);
    });

    test('waypoint red should be 2 distance away from yellow', () {
      expect(Waypoint.red.getDistanceToNext(Waypoint.yellow), 2);
    });

    test('waypoint red should be 6 distance away from red', () {
      expect(Waypoint.red.getDistanceToNext(Waypoint.red), 6);
    });

    test('waypoint violet should be 5 distance away from blue', () {
      expect(Waypoint.violet.getDistanceToNext(Waypoint.blue), 5);
    });
  });

  group('Robot', () {
    test('get optimized waypoints', () {
      final input = 'rybryb';
      List<Waypoint> program = input.runes
          .map((r) => Waypoint.fromLetter(String.fromCharCode(r)))
          .toList();
      final expected = 'rrbbyy';
      List<Waypoint> expectedProgram = expected.runes
          .map((r) => Waypoint.fromLetter(String.fromCharCode(r)))
          .toList();

      final robot = Robot(start: program.first);
      final optimizedWaypoints = robot.getOptimizedWaypoints(program);

      // Should become rrbbyy
      expect(optimizedWaypoints, expectedProgram);
    });
  });

  group('part1', () {
    test('exampleInput', () {
      expect(calculatePart1('obbvb'), 16);
    });

    test('testInput1', () {
      expect(calculatePart1('roygbv'), 11);
    });

    test('testInput2', () {
      expect(calculatePart1('vbgyor'), 30);
    });

    test('testInput3', () {
      expect(calculatePart1('vvvvvv'), 35);
    });

    test('actualInput', () async {
      final line = await File('inputs/day02.txt').readAsString();

      expect(calculatePart1(line), 3963);
    });
  });

  group('part2', () {
    test('exampleInput', () {
      expect(calculatePart2('rybryb'), 32);
    });

    test('testInput1', () {
      expect(calculatePart2('vrvbvg'), 33);
    });

    test('testInput2', () {
      expect(calculatePart2('groovyyoyo'), 55);
    });

    test('testInput3', () {
      expect(calculatePart2('roygbvroygbvroygbv'), 103);
    });

    test('actualInput', () async {
      final line = await File('inputs/day02.txt').readAsString();

      expect(calculatePart2(line), 6427);
    });
  });
}
