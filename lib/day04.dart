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

  // So if we have rbgrbgrbg the repeat is 3, that means at n=0*x and n=1*x and n=2*x where x=3 we need to find r in the sequence
  // I think the startsWith check is too simple. It needs to deconstruct the barcode again

  // To construct a more difficult barcode: o??v???y we do the following:
  // 1. Set the rules: at n=0 we need o, at n=3 we need v, at n=7 we need y. These rules can be in a Map<int, String> perhaps?
  // 2. Start with the first letter of the barcode, fill the buffer "oooooooo"
  // 3. Check the rules, n=0 matches, n=3 does not match
  // 4. try again, this time with a v in the sequence: ovovovov
  // 5. Check the rules, n=0 matches, n=3 matches, n=7 does not match
  // 6. Try again, this time with a y in the sequence: ovyovyovy
  // 7. Check the rules, n=0 matches, n=3 does not match
  // 8. Stuck...

  // Another approach, is there a way we can solve for the unknowns and have an optimized instruction?
  // 1. Set the rules: at n=0 we need o, at n=3 we need v, at n=7 we need y.
  // 2. Try to build a string of at least the input length, containing only the values in the rules (o, v and y)
  // 3. Start with the naive approach: first letter encountered gets filled in the '?' spots: ooovoooy
  // 4. This has instruction cost 8.
  // 5. Try another: ovovoooy, still instruction cost 8
  // 6. Try another: ovvvoooy, still instruction cost 8
  // 7. Stuck, but we will be able to brute force it I think?

  /// Another approach, we have 3 required letters in the barcode,
  /// can we work backwards at what positions we would need them for an instruction of a specific length?
  /// Length: 8 in this case
  /// 1. Set the rules: at n=0 we need o, at n=3 we need v, at n=7 we need y. These rules can be in a Map<int, String> perhaps?
  /// 2. Best-case scenario, we need at least 1 instruction, in this case we need 3 instructions for all characters
  /// 3. First required letter is at n=0 -> o
  /// 4. Second letter required is at n=3 -> v
  /// 5. Third letter required is at n=7 -> y
  /// 6. Setting the length at n=3, we should get y at i, i+1n, i+2n. We should check this with a for loop.
  /// 7. If not, increase the n
  ///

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
