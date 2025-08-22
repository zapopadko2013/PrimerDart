/// Returns the maximum element from a list of `Comparable` items.
T maxElement<T extends Comparable>(List<T> items) {
  if (items.isEmpty) {
    throw ArgumentError('The list must not be empty');
  }

  T max = items.first;
  for (final item in items.skip(1)) {
    if (item.compareTo(max) > 0) {
      max = item;
    }
  }
  return max;
}

void main() {
  final numbers = [3, 7, 2, 10, 5];
  print('Max number: ${maxElement(numbers)}'); // 10

  final strings = ['apple', 'banana', 'pear'];
  print('Max string: ${maxElement(strings)}'); // pear

  final doubles = [1.5, 3.2, 2.8];
  print('Max double: ${maxElement(doubles)}'); // 3.2
}
