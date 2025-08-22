/// Web implementation
class CustomDateTime {
  final DateTime _dt;

  CustomDateTime.now() : _dt = DateTime.now();
  CustomDateTime.fromMicrosecondsSinceEpoch(int us)
      : _dt = DateTime.fromMillisecondsSinceEpoch(us ~/ 1000, isUtc: true);

  int get microsecondsSinceEpoch => _dt.millisecondsSinceEpoch * 1000;

  @override
  String toString() => _dt.toIso8601String();
}