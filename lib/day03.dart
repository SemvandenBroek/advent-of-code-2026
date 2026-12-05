import 'dart:math';

enum GroundType {
  tree,
  ground;

  factory GroundType.fromChar(String c) {
    if (c == '#') {
      return .tree;
    } else if (c == '.') {
      return .ground;
    } else {
      throw Exception('Unrecognized character in grid $c');
    }
  }
}

class Grid(List<List<GroundType>> area) {
  final List<List<GroundType>> _area = area;

  factory Grid.fromPuzzleInput(String input) {
    final lines = input.replaceAll(' ', '').split('\n');
    final area = lines
        .map(
          (line) => line.runes
              .map(
                (charCode) =>
                    GroundType.fromChar(String.fromCharCode(charCode)),
              )
              .toList(),
        )
        .where((list) => list.isNotEmpty)
        .toList();

    return Grid(area);
  }

  bool hasTree(Point<int> position) {
    return _area.elementAt(position.x).elementAt(position.y) == .tree;
  }
}

int calculatePart1(String input) {
  final grid = Grid.fromPuzzleInput(input);
  return 0;
}
