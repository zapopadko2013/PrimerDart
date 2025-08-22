import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Простейшая очередь задач для последовательных файловых операций.
class TaskQueue {
  Future<void> _tail = Future.value();

  Future<T> run<T>(Future<T> Function() task) {
    final completer = Completer<T>();
    _tail = _tail.then((_) => task().then(completer.complete).catchError(completer.completeError));
    return completer.future;
  }
}

Future<void> main() async {
  final file = File('dummy.txt');
  if (!await file.exists()) {
    await file.create(recursive: true);
  }

  final queue = TaskQueue();
  final server = await HttpServer.bind(InternetAddress.anyIPv4, 8080);
  print('HTTP server is running on http://localhost:8080');

  await for (final req in server) {
    // CORS на всякий случай
    req.response.headers.set('Access-Control-Allow-Origin', '*');
    req.response.headers.set('Access-Control-Allow-Methods', 'GET,POST,PUT,DELETE,OPTIONS');
    req.response.headers.set('Access-Control-Allow-Headers', 'Content-Type');

    if (req.method == 'OPTIONS') {
      await req.response.close();
      continue;
    }

    try {
      switch (req.method) {
        case 'GET':
          final content = await queue.run(() async {
            // Читаем как UTF-8 (если файл пуст — вернём пустую строку)
            if (!await file.exists()) return '';
            return await file.readAsString(encoding: utf8);
          });
          req.response
            ..statusCode = HttpStatus.ok
            ..headers.contentType = ContentType('text', 'plain', charset: 'utf-8')
            ..write(content);
          break;

        case 'POST':
          final body = await utf8.decoder.bind(req).join();
          await queue.run(() async {
            final sink = file.openWrite(mode: FileMode.append, encoding: utf8);
            sink.writeln(body);
            await sink.close();
          });
          req.response
            ..statusCode = HttpStatus.created
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'status': 'appended', 'bytes': body.length}));
          break;

        case 'PUT':
          final body = await utf8.decoder.bind(req).join();
          await queue.run(() async {
            await file.writeAsString(body, mode: FileMode.write, encoding: utf8);
          });
          req.response
            ..statusCode = HttpStatus.ok
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'status': 'replaced', 'bytes': body.length}));
          break;

        case 'DELETE':
          await queue.run(() async {
            await file.writeAsString('', mode: FileMode.write, encoding: utf8);
          });
          req.response
            ..statusCode = HttpStatus.ok
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'status': 'cleared'}));
          break;

        default:
          req.response
            ..statusCode = HttpStatus.methodNotAllowed
            ..headers.contentType = ContentType.json
            ..write(jsonEncode({'error': 'Method not allowed'}));
      }
    } catch (e, st) {
      stderr.writeln('Error: $e\n$st');
      req.response
        ..statusCode = HttpStatus.internalServerError
        ..headers.contentType = ContentType.json
        ..write(jsonEncode({'error': e.toString()}));
    } finally {
      await req.response.close();
    }
  }
}
