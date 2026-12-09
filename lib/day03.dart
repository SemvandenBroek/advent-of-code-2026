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

class Square(this.a, this.b, this.c, this.d) {
  Point<int> a;
  Point<int> b;
  Point<int> c;
  Point<int> d;

  @override
  bool operator ==(Object other) {
    if (other is! Square) {
      return false;
    }

    return a == other.a && b == other.b && c == other.c && d == other.d;
  }

  /// Checks if any of the square's points are equal
  bool sharesPoints(Square other) {
    return a == other.a || b == other.b || c == other.c || d == other.d;
  }
}

class Grid(this._area) {
  final List<List<GroundType>> _area;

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

  Point<int> get dimensions {
    return Point(width, height);
  }

  int get height {
    return _area.length;
  }

  int get width {
    return _area.first.length;
  }

  /// Part 1 of the solution does not say that rectangles need to be taken into account, only squares.
  Set<Square> findTreeSquares() {
    final Set<Square> squaresSet = {};

    for (var row = 0; row < height; row++) {
      final line = _area.elementAt(row);
      for (var column = 0; column < width; column++) {
        final element = line.elementAt(column);

        if (element == .tree) {
          /// Setup the coordinates of a square, a is the leftmost top corner, then clockwise b, c and d
          /// A -- B
          /// |    |
          /// D -- C
          final pointA = Point(column, row);
          Point<int>? pointB;
          Point<int>? pointC;
          Point<int>? pointD;

          // Iterate outward, what can we find?
          for (
            var columnSearchIndex = column + 1;
            columnSearchIndex < width;
            columnSearchIndex++
          ) {
            final columnOffset = columnSearchIndex - column;
            // Check if the column entry is a tree
            final searchElement = line.elementAt(columnSearchIndex);
            if (searchElement != .tree) {
              continue;
            }

            pointB = Point(columnSearchIndex, pointA.y);
            if (!hasTree(pointB)) {
              continue;
            }

            // We can't search outside of the height of this Grid
            if (pointA.y + columnOffset >= height) {
              continue;
            }

            // Because it's a square, point C needs to be the same amount of steps down as we are to the right of A
            pointC = Point(columnSearchIndex, pointA.y + columnOffset);
            if (!hasTree(pointC)) {
              continue;
            }
            pointD = Point(column, pointA.y + columnOffset);
            if (!hasTree(pointD)) {
              continue;
            }

            final square = Square(pointA, pointB, pointC, pointD);
            squaresSet.add(square);
          }
        }
      }
    }

    return squaresSet;
  }

  /// Part 2 of the solution does not say that rectangles need to be taken into account, only squares. But they can be rotated
  Set<Square> findRotatedTreeSquares() {
    final Set<Square> squaresSet = {};

    for (var row = 0; row < height; row++) {
      final line = _area.elementAt(row);
      for (var column = 0; column < width; column++) {
        final element = line.elementAt(column);

        if (element == .tree) {
          /// Setup the coordinates of a square, a is the leftmost top corner, then clockwise b, c and d
          /// A -- B
          /// |    |
          /// D -- C
          final pointA = Point(column, row);
          Point<int>? pointB;
          Point<int>? pointC;
          Point<int>? pointD;

          // Iterate outward, what can we find?
          for (
            var columnSearchIndex = column + 1;
            columnSearchIndex < width;
            columnSearchIndex++
          ) {
            final columnOffset = columnSearchIndex - column;
            // Check if the column entry is a tree
            final searchElement = line.elementAt(columnSearchIndex);
            if (searchElement != .tree) {
              continue;
            }

            pointB = Point(columnSearchIndex, pointA.y);
            if (!hasTree(pointB)) {
              continue;
            }

            // We can't search outside of the height of this Grid
            if (pointA.y + columnOffset >= height) {
              continue;
            }

            // Because it's a square, point C needs to be the same amount of steps down as we are to the right of A
            pointC = Point(columnSearchIndex, pointA.y + columnOffset);
            if (!hasTree(pointC)) {
              continue;
            }
            pointD = Point(column, pointA.y + columnOffset);
            if (!hasTree(pointD)) {
              continue;
            }

            final square = Square(pointA, pointB, pointC, pointD);
            squaresSet.add(square);
          }
        }
      }
    }

    return squaresSet;
  }

  bool hasTree(Point<int> position) {
    return _area.elementAt(position.x).elementAt(position.y) == .tree;
  }
}

int calculatePart1(String input) {
  final grid = Grid.fromPuzzleInput(input);
  final set = grid.findTreeSquares();

  return set.length;
}

int calculatePart2(String input) {
  final grid = Grid.fromPuzzleInput(input);
  final set = grid.findRotatedTreeSquares();

  return set.length;
}
