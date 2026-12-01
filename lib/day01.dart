int _calculate(List<int> numbers, Comparator<MapEntry<int, int>> sortFunction) {
  Map<int, int> numberCount = {};

  for (final number in numbers) {
    numberCount.update(number, (value) => value + 1, ifAbsent: () => 0);
  }

  final entries = numberCount.entries.toList();
  entries.sort(sortFunction);

  return entries
      .getRange(0, 3)
      .fold(1, ((previousValue, element) => previousValue * element.key));
}

int calculatePart1(List<int> numbers) {
  return _calculate(numbers, (a, b) => b.value.compareTo(a.value));
}

int calculatePart2(List<int> numbers) {
  return _calculate(numbers, (a, b) => a.value.compareTo(b.value));
}
