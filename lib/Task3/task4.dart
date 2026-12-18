void main() {
  List<String> words = [
    'dart',
    'flutter',
    'code',
    'dart',
    'app',
    'flutter',
    'dart',
  ];
  Map<String, int> wordCount = words.fold({}, (map, word) {
    map[word] = (map[word] ?? 0) + 1;
    return map;
  });
  var mostRepeated = wordCount.entries.reduce(
    (a, b) => a.value > b.value ? a : b,
  );
// Count how many times each word appears.
  print('Frequencies: $wordCount');
  print('Unique words: ${wordCount.keys.toList()}');
  print('Total unique: ${wordCount.length}');
  print('Most repeated: ${mostRepeated.key} (${mostRepeated.value})');
}
