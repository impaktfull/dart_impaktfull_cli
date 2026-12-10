import 'package:impaktfull_cli/src/core/model/error/impaktfull_cli_error.dart';

class ImpaktfullCliProcessRunnerError extends ImpaktfullCliError {
  /// Everything the process wrote to stdout and stderr, as it was written.
  /// It can hold secrets: never print it, read it (like the TestFlight upload
  /// does to recognise known failures).
  final String errorOutput;

  /// The same output, safe to print: every line of a masked stream is
  /// `****`. The failure report shows its last lines.
  final String logOutput;

  ImpaktfullCliProcessRunnerError(
    super.message,
    this.errorOutput, {
    this.logOutput = '',
  });

  /// The last [count] lines of [logOutput], without trailing empty lines.
  List<String> logOutputTail({int count = 60}) {
    final lines = logOutput.trimRight().split('\n');
    if (lines.length == 1 && lines.first.isEmpty) return const [];
    return lines.length <= count ? lines : lines.sublist(lines.length - count);
  }
}
