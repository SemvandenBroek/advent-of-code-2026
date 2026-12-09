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

  @override
  int get hashCode => a.hashCode + b.hashCode + c.hashCode + d.hashCode;

  // Returns a rotated square, along pivot point A
  Square rotate(int steps) {
    return Square(
      a,
      b + Point(0, steps),
      c + Point(-steps, steps),
      d + Point(-steps, 0),
    );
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

  bool isTree(Point<int> position) {
    return _area.elementAt(position.y).elementAt(position.x) == .tree;
  }

  bool pointWithinBoundaries(Point point) {
    if (point.x < 0 || point.x >= width) {
      return false;
    }

    if (point.y < 0 || point.y >= height) {
      return false;
    }

    return true;
  }

  bool squareWithinBoundaries(Square square) {
    if (!pointWithinBoundaries(square.a)) {
      return false;
    }

    if (!pointWithinBoundaries(square.b)) {
      return false;
    }

    if (!pointWithinBoundaries(square.c)) {
      return false;
    }

    if (!pointWithinBoundaries(square.d)) {
      return false;
    }

    return true;
  }

  bool isTreeSquare(Square square) {
    if (!isTree(square.a)) {
      return false;
    }

    if (!isTree(square.b)) {
      return false;
    }

    if (!isTree(square.c)) {
      return false;
    }

    if (!isTree(square.d)) {
      return false;
    }

    return true;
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

          for (
            var columnSearchIndex = column + 1;
            columnSearchIndex <= width;
            columnSearchIndex++
          ) {
            final columnOffset = columnSearchIndex - column;
            final pointB = Point(columnSearchIndex, pointA.y);
            final pointC = Point(columnSearchIndex, pointA.y + columnOffset);
            final pointD = Point(column, pointA.y + columnOffset);

            // Calculate a normal square
            final square = Square(pointA, pointB, pointC, pointD);

            // Permutate squares, calculate a max 45 degree rotation
            for (var steps = 0; steps < height - 1; steps++) {
              final rotatedSquare = square.rotate(steps);

              if (!squareWithinBoundaries(rotatedSquare)) {
                continue;
              }

              if (isTreeSquare(rotatedSquare)) {
                squaresSet.add(rotatedSquare);
              }
            }
          }
        }
      }
    }

    return squaresSet;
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
            if (!isTree(pointB)) {
              continue;
            }

            // We can't search outside of the height of this Grid
            if (pointA.y + columnOffset >= height) {
              continue;
            }

            // Because it's a square, point C needs to be the same amount of steps down as we are to the right of A
            pointC = Point(columnSearchIndex, pointA.y + columnOffset);
            if (!isTree(pointC)) {
              continue;
            }
            pointD = Point(column, pointA.y + columnOffset);
            if (!isTree(pointD)) {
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
}

int calculatePart1(String input) {
  final grid = Grid.fromPuzzleInput(input);
  final set = grid.findRotatedTreeSquares();

  return set.length;
}

int calculatePart2(String input) {
  final grid = Grid.fromPuzzleInput(input);
  final set = grid.findRotatedTreeSquares();

  return set.length;
}
