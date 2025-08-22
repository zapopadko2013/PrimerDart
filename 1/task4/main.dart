import 'custom_datetime.dart';

void main() {
  final dt = CustomDateTime.now();
  print('Now: $dt');
  print('Microseconds: ${dt.microsecondsSinceEpoch}');

  final dt2 = CustomDateTime.fromMicrosecondsSinceEpoch(1_000_000);
  print('From microseconds: $dt2');
}