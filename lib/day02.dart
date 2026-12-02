// const waypointOrder = 'roygbv';
List<Waypoint> waypointList = List<Waypoint>.from([
  Waypoint.red,
  Waypoint.orange,
  Waypoint.yellow,
  Waypoint.green,
  Waypoint.blue,
  Waypoint.violet,
]);

enum Waypoint {
  red,
  orange,
  yellow,
  green,
  blue,
  violet;

  static Waypoint fromLetter(String c) => switch (c) {
    'r' => .red,
    'o' => .orange,
    'y' => .yellow,
    'g' => .green,
    'b' => .blue,
    'v' => .violet,
    _ => throw FormatException("$c is not a recognized waypoint"),
  };

  int getDistanceToNext(Waypoint waypoint) {
    if (waypoint == this) {
      return waypointList.length;
    }

    return (waypointList.indexOf(waypoint) - waypointList.indexOf(this)) %
        waypointList.length;
  }
}

class Robot({required final Waypoint start}) {
  Waypoint _currentWaypoint = start;
  int _totalDistanceTravelled = 0;
  int _mostRecentDistanceTravelled = 0;

  void moveToWaypoint(Waypoint p) {
    _mostRecentDistanceTravelled = _currentWaypoint.getDistanceToNext(p);
    _totalDistanceTravelled += _currentWaypoint.getDistanceToNext(p);
    _currentWaypoint = p;
  }

  Waypoint get currentWaypoint => _currentWaypoint;
  int get totalDistanceTravelled => _totalDistanceTravelled;
  int get mostRecentDistanceTravelled => _mostRecentDistanceTravelled;
}

int calculatePart1(String inputProgram) {
  List<Waypoint> program = inputProgram.runes
      .map((r) => Waypoint.fromLetter(String.fromCharCode(r)))
      .toList();
  final robot = Robot(start: .red);

  for (final waypoint in program) {
    robot.moveToWaypoint(waypoint);
  }

  return robot.totalDistanceTravelled;
}
