import 'dart:io';

import 'package:impaktfull_cli/src/core/model/error/impaktfull_cli_process_runner_error.dart';
import 'package:impaktfull_cli/src/core/util/process/process_runner.dart';
import 'package:path/path.dart';
import 'package:test/test.dart';

void main() {
  const processRunner = CliProcessRunner();
  final dart = Platform.resolvedExecutable;
  late Directory tempDir;
  late String script;

  setUpAll(() {
    tempDir = Directory.systemTemp.createTempSync('process_runner_test');
    script = join(tempDir.path, 'script.dart');
    File(script).writeAsStringSync(r'''
import 'dart:io';

void main(List<String> args) {
  switch (args.first) {
    case 'big':
      // Far larger than one stdout chunk, with multi-byte characters that
      // end up split over chunk boundaries.
      for (var i = 0; i < 20000; i++) {
        stdout.writeln('line $i ✅ héllo');
      }
    case 'exit':
      stderr.writeln('something failed');
      exit(3);
    case 'secret':
      stdout.writeln('the secret is hunter2');
      stderr.writeln('could not use it');
      exit(1);
    case 'kill':
      stdout.writeln('about to be killed');
      Process.killPid(pid, ProcessSignal.sigkill);
      sleep(const Duration(seconds: 5));
  }
}
''');
  });

  tearDownAll(() => tempDir.deleteSync(recursive: true));

  group('CliProcessRunner', () {
    test('never loses the output of processes that run in parallel', () async {
      for (var i = 0; i < 10; i++) {
        final results = await List.generate(
          16,
          (_) => processRunner.runProcess([dart, '--version']),
        ).wait;
        for (final result in results) {
          expect(result, contains('Dart SDK version'));
        }
      }
    });

    test('returns large output unchanged', () async {
      final result = await processRunner.runProcess([dart, script, 'big']);
      final lines = result.split('\n');
      expect(lines, hasLength(20000));
      for (var i = 0; i < lines.length; i++) {
        expect(lines[i], 'line $i ✅ héllo');
      }
    });

    test('throws with the output when the process fails', () async {
      expect(
        () => processRunner.runProcess([dart, script, 'exit']),
        throwsA(
          isA<ImpaktfullCliProcessRunnerError>().having(
            (e) => e.errorOutput,
            'errorOutput',
            contains('something failed'),
          ),
        ),
      );
    });

    test('keeps a masked stream out of the output it may print', () async {
      expect(
        () => processRunner.runProcess([
          dart,
          script,
          'secret',
        ], maskOutput: true),
        throwsA(
          isA<ImpaktfullCliProcessRunnerError>()
              .having((e) => e.errorOutput, 'errorOutput', contains('hunter2'))
              .having(
                (e) => e.logOutput,
                'logOutput',
                isNot(contains('hunter2')),
              )
              .having(
                (e) => e.logOutput,
                'logOutput',
                contains('could not use it'),
              )
              .having((e) => e.logOutput, 'logOutput', contains('****')),
        ),
      );
    });

    test('names the signal that killed the process', () async {
      expect(
        () => processRunner.runProcess([dart, script, 'kill']),
        throwsA(
          isA<ImpaktfullCliProcessRunnerError>()
              .having(
                (e) => e.message,
                'message',
                contains('was killed by SIGKILL (signal 9)'),
              )
              .having((e) => e.logOutputTail(), 'logOutputTail', [
                'about to be killed',
              ]),
        ),
      );
    }, skip: Platform.isWindows ? 'Windows has no signals' : false);

    test('finds executables in the paths added to PATH', () async {
      final binDir = Directory(join(tempDir.path, 'bin'))..createSync();
      if (Platform.isWindows) {
        File(
          join(binDir.path, 'impaktfull_fake_tool.bat'),
        ).writeAsStringSync('@echo fake tool\r\n');
      } else {
        final tool = File(join(binDir.path, 'impaktfull_fake_tool'))
          ..writeAsStringSync('#!/bin/sh\necho fake tool\n');
        await Process.run('chmod', ['+x', tool.path]);
      }
      ProcessRunner.updatePath(pathsToAdd: [binDir.path]);

      final result = await processRunner.runProcess(['impaktfull_fake_tool']);
      expect(result, 'fake tool');
    });
  });

  group('ProcessRunner.resolveExecutable', () {
    test('finds an executable in the given path, not the parent PATH', () {
      if (Platform.isWindows) return;
      final first = Directory(join(tempDir.path, 'first'))..createSync();
      final second = Directory(join(tempDir.path, 'second'))..createSync();
      // Not executable: skipped, like a shell would.
      File(join(first.path, 'tool')).writeAsStringSync('#!/bin/sh\n');
      final tool = File(join(second.path, 'tool'))
        ..writeAsStringSync('#!/bin/sh\n');
      Process.runSync('chmod', ['+x', tool.path]);

      expect(
        ProcessRunner.resolveExecutable(
          'tool',
          path: '${first.path}:${second.path}',
          isWindows: false,
        ),
        tool.path,
      );
    });

    test('leaves a name it cannot find, a path, and Windows alone', () {
      expect(
        ProcessRunner.resolveExecutable(
          'not-there',
          path: tempDir.path,
          isWindows: false,
        ),
        'not-there',
      );
      expect(
        ProcessRunner.resolveExecutable(
          './run.sh',
          path: tempDir.path,
          isWindows: false,
        ),
        './run.sh',
      );
      expect(
        ProcessRunner.resolveExecutable(
          'flutter',
          path: r'C:\flutter\bin',
          isWindows: true,
        ),
        'flutter',
      );
    });
  });

  group('ProcessRunner.buildPath', () {
    test('appends the paths with `:` on macOS and Linux', () {
      final path = ProcessRunner.buildPath(
        currentPath: '/usr/bin',
        home: '/home/ci',
        pathsToAdd: [r'$HOME/.pub-cache/bin', '/opt/flutter/bin'],
        isWindows: false,
      );
      expect(path, '/usr/bin:/home/ci/.pub-cache/bin:/opt/flutter/bin');
    });

    test('appends the paths with `;` on Windows', () {
      final path = ProcessRunner.buildPath(
        currentPath: r'C:\Windows',
        home: r'C:\Users\ci',
        pathsToAdd: [r'$HOME\fvm\default\bin'],
        isWindows: true,
      );
      expect(path, r'C:\Windows;C:\Users\ci\fvm\default\bin');
    });

    test('works without a PATH or HOME', () {
      final path = ProcessRunner.buildPath(
        currentPath: null,
        home: null,
        pathsToAdd: ['/opt/flutter/bin'],
        isWindows: false,
      );
      expect(path, '/opt/flutter/bin');
    });
  });

  group('describeExitCode', () {
    test('an exit code', () {
      expect(describeExitCode(3), 'exited with code 3');
    });

    test('a kill', () {
      expect(
        describeExitCode(-9),
        Platform.isWindows
            ? 'exited with code -9'
            : startsWith(
                'was killed by SIGKILL (signal 9): it did not fail by itself',
              ),
      );
    });

    test('a signal without a name', () {
      expect(
        describeExitCode(-40),
        Platform.isWindows ? 'exited with code -40' : 'was killed by signal 40',
      );
    });
  });

  group('logOutputTail', () {
    test('the last lines, without trailing empty lines', () {
      final error = ImpaktfullCliProcessRunnerError(
        'failed',
        '',
        logOutput: '${List.generate(100, (i) => 'line $i').join('\n')}\n\n',
      );
      expect(error.logOutputTail(count: 3), ['line 97', 'line 98', 'line 99']);
    });

    test('nothing for no output', () {
      expect(
        ImpaktfullCliProcessRunnerError('failed', '').logOutputTail(),
        isEmpty,
      );
    });
  });
}
