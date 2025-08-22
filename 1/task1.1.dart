extension YmdHmsFormat on DateTime {
  
  String toYmdHms() {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    final hh = hour.toString().padLeft(2, '0');
    final mm = minute.toString().padLeft(2, '0');
    final ss = second.toString().padLeft(2, '0');
    return '$y.$m.$d $hh:$mm:$ss';
  }
}

void main() {
  // Пример: фиксированная дата
  final dt = DateTime(2023, 1, 1, 0, 0, 0);
  print(dt.toYmdHms()); // 2023.01.01 00:00:00

  // Пример: текущее локальное время
  print(DateTime.now().toYmdHms());

  // Если нужно строго UTC:
  print(DateTime.now().toUtc().toYmdHms());
}