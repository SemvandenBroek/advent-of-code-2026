List<Waypoint> _defaultWaypointList = List<Waypoint>.from([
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
      return _defaultWaypointList.length;
    }

    return (_defaultWaypointList.indexOf(waypoint) -
            _defaultWaypointList.indexOf(this)) %
        _defaultWaypointList.length;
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

  List<Waypoint> getOptimizedWaypoints(List<Waypoint> program) {
    final result = List<Waypoint>.from(program);
    result.sort(
      (a, b) =>
          start.getDistanceToNext(a) > start.getDistanceToNext(b) ? -1 : 1,
    );

    return result;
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

int calculatePart2(String inputProgram) {
  List<Waypoint> program = inputProgram.runes
      .map((r) => Waypoint.fromLetter(String.fromCharCode(r)))
      .toList();
  final robot = Robot(start: .red);

  final waypoints = robot.getOptimizedWaypoints(program);
  for (final waypoint in waypoints) {
    robot.moveToWaypoint(waypoint);
  }

  return robot.totalDistanceTravelled;
}
