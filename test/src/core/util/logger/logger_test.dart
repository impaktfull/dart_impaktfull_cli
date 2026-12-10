import 'dart:async';
import 'dart:io';

import 'package:impaktfull_cli/src/core/model/error/impaktfull_cli_process_runner_error.dart';
import 'package:impaktfull_cli/src/core/util/logger/logger.dart';
import 'package:test/test.dart';

void main() {
  late Directory previous;
  late Directory tempDir;

  setUp(() {
    previous = Directory.current;
    tempDir = Directory.systemTemp.createTempSync('logger_test');
    Directory.current = tempDir;
    ImpaktfullCliLogger.init();
  });

  tearDown(() {
    ImpaktfullCliLogger.enableVerbose(isVerboseLoggingEnabled: false);
    Directory.current = previous;
    tempDir.deleteSync(recursive: true);
  });

  String report(Object error, {required bool verbose}) {
    ImpaktfullCliLogger.enableVerbose(isVerboseLoggingEnabled: verbose);
    final printed = StringBuffer();
    runZoned(
      () => ImpaktfullCliLogger.failSpinner(error, StackTrace.empty),
      zoneSpecification: ZoneSpecification(
        print: (_, _, _, line) => printed.writeln(line),
      ),
    );
    return printed.toString();
  }

  final error = ImpaktfullCliProcessRunnerError(
    '`fvm flutter build apk` exited with code 1',
    'the raw output, with password hunter2',
    logOutput:
        'Running Gradle task\n****\n* What went wrong:\nExecution failed for task \':app:lintVitalAnalyzeRelease\'.\n',
  );

  group('a failed command', () {
    test('shows the end of its output without verbose logging', () {
      final printed = report(error, verbose: false);
      expect(printed, contains('`fvm flutter build apk` exited with code 1'));
      expect(printed, contains('The last 4 lines of its output:'));
      expect(printed, contains('* What went wrong:'));
      expect(
        printed,
        contains("Execution failed for task ':app:lintVitalAnalyzeRelease'."),
      );
      expect(printed, isNot(contains('hunter2')));
    });

    test(
      'does not repeat its output with verbose logging, which printed it already',
      () {
        final printed = report(error, verbose: true);
        expect(printed, contains('`fvm flutter build apk` exited with code 1'));
        expect(printed, isNot(contains('The last')));
      },
    );
  });
}
