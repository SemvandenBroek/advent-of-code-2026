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
    return Point(_area.first.length, _area.length);
  }

  Set<Square> findTreeSquares() {
    final Set<Square> squaresSet = {};

    for (var i = 0; i < _area.length; i++) {
      final line = _area.elementAt(i);
      for (var j = 0; j < line.length; j++) {
        final element = line.elementAt(j);

        if (element == .tree) {
          /// Setup the coordinates of a square, a is the leftmost top corner, then clockwise b, c and d
          /// A -- B
          /// |    |
          /// D -- C
          final pointA = Point(j, i);
          Point<int>? pointB;
          Point<int>? pointC;
          Point<int>? pointD;

          // Calculate point B: search to the right of A
          for (
            var lineSearchIndex = j + 1;
            lineSearchIndex < line.length;
            lineSearchIndex++
          ) {
            final searchElement = line.elementAt(lineSearchIndex);
            if (searchElement == .tree) {
              pointB = Point(lineSearchIndex, i);
              break;
            }
          }

          // Early exit, point B was not found
          if (pointB == null) {
            continue;
          }

          // Calculate point C: search downwards from B
          for (
            var columnSearchIndex = pointB.y + 1;
            columnSearchIndex < _area.length;
            columnSearchIndex++
          ) {
            final searchElement = _area
                .elementAt(columnSearchIndex)
                .elementAt(pointB.x);
            if (searchElement == .tree) {
              pointC = Point(pointB.x, columnSearchIndex);
              break;
            }
          }

          // Early exit, point C was not found
          if (pointC == null) {
            continue;
          }

          // Calculate point D: search to the left of point C
          for (
            var lineSearchIndex = pointC.x - 1;
            lineSearchIndex >= 0;
            lineSearchIndex--
          ) {
            final searchElement = _area
                .elementAt(pointC.y)
                .elementAt(lineSearchIndex);
            if (searchElement == .tree) {
              pointD = Point(lineSearchIndex, pointC.y);
              break;
            }
          }

          // Early exit, point D was not found
          if (pointD == null) {
            continue;
          }

          // Invariant check, the path from point A to point D should be unobstructed
          var pointAtoPointDObstructed = false;
          for (
            var columnSearchIndex = pointA.y + 1;
            columnSearchIndex < pointD.y;
            columnSearchIndex++
          ) {
            final searchElement = _area
                .elementAt(columnSearchIndex)
                .elementAt(pointA.x);
            if (searchElement != .ground) {
              pointAtoPointDObstructed = true;
              break;
            }
          }

          // Invariant check 2, point D should have the same X coordinate as point A and the path should be unobstructed
          if (pointAtoPointDObstructed == true || pointD.x != pointA.x) {
            continue;
          }

          // Create square
          final square = Square(pointA, pointB, pointC, pointD);
          squaresSet.add(square);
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
