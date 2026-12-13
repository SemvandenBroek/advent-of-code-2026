import 'dart:math';

enum BarcodeColor {
  red,
  orange,
  yellow,
  green,
  blue,
  violet,
  unknown;

  static BarcodeColor fromLetter(String c) => switch (c) {
    'r' => .red,
    'o' => .orange,
    'y' => .yellow,
    'g' => .green,
    'b' => .blue,
    'v' => .violet,
    '?' => .unknown,
    _ => throw FormatException("$c is not a recognized barcode color"),
  };

  @override
  String toString() {
    return switch (this) {
      .red => 'r',
      .orange => 'o',
      .yellow => 'y',
      .green => 'g',
      .blue => 'b',
      .violet => 'v',
      .unknown => '?',
    };
  }
}

class BarcodePrinter {
  int _cost = 0;
  final List<BarcodeColor> _instructions = [];
  String _buffer = "";

  void addInstructions(List<BarcodeColor> instructions) {
    _instructions.addAll(instructions);
    _cost += instructions.length;
  }

  /// Executes the stored instruction once
  void print() {
    _buffer += _instructions.join();
  }

  void resetBuffer() {
    _buffer = "";
  }

  String get buffer => _buffer;
  int get cost => _cost;
}

int calculateLineCost(String line) {
  final lineCharacters = line.runes
      .map((rune) => BarcodeColor.fromLetter(String.fromCharCode(rune)))
      .toList();

  final uniqueCharacters = lineCharacters
      .where((character) => character != .unknown)
      .toSet();

  final requiredCharacters = {
    for (final (index, color) in lineCharacters.indexed)
      if (color != .unknown) index: color,
  };

  // Minimum of requiredLetters required in the instruction, maximum of linelength
  final minimumInstructionLength = max(uniqueCharacters.length, 1);
  for (
    var instructionLength = minimumInstructionLength;
    instructionLength <= line.length;
    instructionLength++
  ) {
    var instructionLongEnough = true;

    requiredCharacters.forEach((index, instruction) {
      var characterFoundAtPositions = true;

      for (var n = 0; n < lineCharacters.length; n++) {
        final checkElement = lineCharacters.elementAtOrNull(
          index + n * instructionLength,
        );

        if (checkElement != instruction &&
            checkElement != .unknown &&
            checkElement != null) {
          characterFoundAtPositions = false;
          break;
        }
      }

      if (characterFoundAtPositions == false) {
        instructionLongEnough = false;
      }
    });

    // Conclusion
    if (instructionLongEnough == true) {
      return instructionLength;
    }
  }

  return minimumInstructionLength;
}

int calculatePart1(String input) {
  final lines = input.trim().split('\n').map((line) => line.trim());
  int cost = 0;

  for (final line in lines) {
    cost += calculateLineCost(line);
  }

  return cost;
}

int calculatePart2(String input) {
  final line = input.replaceAll('\n', '').replaceAll(' ', '');
  return calculateLineCost(line);
}
