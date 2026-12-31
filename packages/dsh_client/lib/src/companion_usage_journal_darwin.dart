import 'dart:convert';
import 'dart:io';

/// Counts process handles to [path] through `lsof`; Darwin `/dev/fd` entries
/// are not links to the underlying files.
int? companionDarwinJournalHandleCount(String path) {
  if (!Platform.isMacOS) return null;
  try {
    final result = Process.runSync('/usr/sbin/lsof', ['-nP', '-a', '-p', '$pid', '-Ff', path]);
    if (result.exitCode != 0 || result.stderr != '') return null;
    return const LineSplitter().convert(result.stdout as String).where((line) => line.startsWith('f')).length;
  } on ProcessException {
    return null;
  }
}
