// Writing secrets to disk so only their owner can read them, and so a
// crash leaves the old file or the new one, never half of either.
import 'dart:io';

/// Runs a program, as [Process.run] does.
typedef ProgramRunner = Future<ProcessResult> Function(
  String program,
  List<String> arguments,
);

final class OwnerOnlyFiles {
  const OwnerOnlyFiles({this._run = Process.run});

  final ProgramRunner _run;

  /// Replaces [file] with [text] in one step. The new file is made
  /// owner-only before the text goes into it, and so is its folder when
  /// this creates it; a folder that already exists keeps its mode.
  Future<void> replace(File file, String text) async {
    final folder = file.parent;
    if (!await folder.exists()) {
      await folder.create(recursive: true);
      await _ownerOnly('700', folder.path);
    }
    final staging = File('${file.path}.new');
    await staging.writeAsString('');
    try {
      await _ownerOnly('600', staging.path);
    } on FileSystemException {
      await staging.delete();
      rethrow;
    }
    await staging.writeAsString(text, flush: true);
    await staging.rename(file.path);
  }

  Future<void> _ownerOnly(String mode, String path) async {
    final chmod = await _run('chmod', [mode, path]);
    if (chmod.exitCode != 0) {
      throw FileSystemException(
        'could not make it owner-only: ${chmod.stderr}',
        path,
      );
    }
  }
}
