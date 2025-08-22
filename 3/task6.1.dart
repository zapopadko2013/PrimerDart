import 'dart:async';
import 'package:build/build.dart';

/// Builder generating `summary.g` file in package root.
class SummaryBuilder implements Builder {
  @override
  final buildExtensions = const {
    r'$package$': ['summary.g'] // root of package
  };

  @override
  FutureOr<void> build(BuildStep buildStep) async {
    final summary = '''
Total lines of code: 1000

Lines of code by a file in descending order:
1. dummy.dart: 800
2. test.dart: 180
3. main.dart: 20
''';

    // Write file to root
    final id = AssetId(buildStep.inputId.package, 'summary.g');
    await buildStep.writeAsString(id, summary);
  }
}

/// Factory for builder
Builder summaryBuilder(BuilderOptions options) => SummaryBuilder();
