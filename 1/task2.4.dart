import 'dart:isolate';

/// Проверка на простоту числа
bool isPrime(int n) {
  if (n < 2) return false;
  if (n == 2) return true;
  if (n % 2 == 0) return false;
  for (int i = 3; i * i <= n; i += 2) {
    if (n % i == 0) return false;
  }
  return true;
}

/// Задача для isolate: посчитать сумму простых в диапазоне
Future<int> sumPrimesInRange(int start, int end) async {
  final p = ReceivePort();
  await Isolate.spawn(_worker, [start, end, p.sendPort]);
  return await p.first as int;
}

void _worker(List<dynamic> args) {
  final int start = args[0];
  final int end = args[1];
  final SendPort send = args[2];

  int sum = 0;
  for (int i = start; i <= end; i++) {
    if (isPrime(i)) sum += i;
  }

  send.send(sum);
}

Future<void> main() async {
  const N = 100000; // до какого числа считаем
  const workers = 4; // количество изолятов

  final int chunkSize = (N / workers).ceil();
  final futures = <Future<int>>[];

  for (int i = 0; i < workers; i++) {
    final start = i * chunkSize + 1;
    final end = (i + 1) * chunkSize;
    if (start > N) break;
    futures.add(sumPrimesInRange(start, end > N ? N : end));
  }

  final results = await Future.wait(futures);
  final total = results.reduce((a, b) => a + b);

  print('Sum of primes up to $N = $total');
}
