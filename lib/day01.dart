int calculatePart1(List<int> numbers) {
  Map<int, int> numberCount = {};

  for (final number in numbers) {
    numberCount.update(number, (value) => value + 1, ifAbsent: () => 0);
  }

  final entries = numberCount.entries.toList();
  entries.sort((a, b) => b.value.compareTo(a.value));

  final answer = entries
      .getRange(0, 3)
      .fold(1, ((previousValue, element) => previousValue * element.key));

  return answer;
}

int calculatePart2(List<int> numbers) {
  Map<int, int> numberCount = {};

  for (final number in numbers) {
    numberCount.update(number, (value) => value + 1, ifAbsent: () => 0);
  }

  final entries = numberCount.entries.toList();
  entries.sort((a, b) => a.value.compareTo(b.value));

  final answer = entries
      .getRange(0, 3)
      .fold(1, ((previousValue, element) => previousValue * element.key));

  return answer;
}
