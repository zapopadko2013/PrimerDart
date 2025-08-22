extension LinkParser on String {
  List<String> parseLinks() {
    final regex = RegExp(r'(https?:\/\/[^\s]+|[a-zA-Z0-9.-]+\.[a-zA-Z]{2,})');
    final result = <String>[];
    var lastIndex = 0;

    for (final match in regex.allMatches(this)) {
      if (match.start > lastIndex) {
        result.add("Text('${substring(lastIndex, match.start)}')");
      }
      result.add("Link('${match.group(0)}')");
      lastIndex = match.end;
    }

    if (lastIndex < length) {
      result.add("Text('${substring(lastIndex)}')");
    }

    return result;
  }
}

void main() {
  final input = 'Hello, google.com, yay';
  print(input.parseLinks());
  // [Text('Hello, '), Link('google.com'), Text(', yay')]
}
