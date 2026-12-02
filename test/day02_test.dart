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
}
