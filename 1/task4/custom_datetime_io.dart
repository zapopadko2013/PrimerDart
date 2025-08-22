/// Native implementation
class CustomDateTime {
  final DateTime _dt;

  CustomDateTime.now() : _dt = DateTime.now();
  CustomDateTime.fromMicrosecondsSinceEpoch(int us)
      : _dt = DateTime.fromMicrosecondsSinceEpoch(us);

  int get microsecondsSinceEpoch => _dt.microsecondsSinceEpoch;

  @override
  String toString() => _dt.toIso8601String();
}