import 'dart:io';

import 'package:path/path.dart' as p;

import 'desktop_tools_settings.dart';

class BlockbenchLauncher {
  static bool isModel(String path) {
    final name = p.basename(path).toLowerCase();
    return name.endsWith('.geo.json') ||
        name.endsWith('.geometry.json') ||
        name.endsWith('.bbmodel');
  }

  static bool isGeometry(String path) =>
      isModel(path) && path.toLowerCase().endsWith('.json');

  static Future<void> open(String path) async {
    final model = p.absolute(path);
    if (!isModel(model) || !await File(model).exists()) {
      throw StateError('Model file is missing or unsupported.');
    }
    final settings = DesktopToolsSettings.instance;
    await settings.ready;
    final configured = settings.blockbenchPath;
    if (Platform.isMacOS &&
        (configured.isEmpty || configured.toLowerCase().endsWith('.app'))) {
      final result = await Process.run('/usr/bin/open', [
        '-a',
        configured.isEmpty ? 'Blockbench' : configured,
        model,
      ]);
      if (result.exitCode != 0) {
        throw StateError('Blockbench could not be opened: ${result.stderr}');
      }
      return;
    }
    String? executable;
    if (configured.isNotEmpty) {
      if (!p.isAbsolute(configured) || !await File(configured).exists()) {
        throw StateError(
          'Set an absolute Blockbench executable path in Settings.',
        );
      }
      if (Platform.isWindows && !configured.toLowerCase().endsWith('.exe')) {
        throw StateError(
          'Select Blockbench.exe, not a batch script or shortcut.',
        );
      }
      executable = configured;
    } else if (Platform.isWindows) {
      final env = Platform.environment;
      final candidates = [
        if (env['LOCALAPPDATA'] != null)
          p.join(
            env['LOCALAPPDATA']!,
            'Programs',
            'Blockbench',
            'Blockbench.exe',
          ),
        if (env['ProgramFiles'] != null)
          p.join(env['ProgramFiles']!, 'Blockbench', 'Blockbench.exe'),
        if (env['ProgramFiles(x86)'] != null)
          p.join(env['ProgramFiles(x86)']!, 'Blockbench', 'Blockbench.exe'),
      ];
      for (final candidate in candidates) {
        if (await File(candidate).exists()) {
          executable = candidate;
          break;
        }
      }
      if (executable == null) {
        throw StateError(
          'Blockbench not found. Configure Blockbench.exe in Settings → External Tools.',
        );
      }
    } else if (Platform.isLinux) {
      executable = 'blockbench';
    } else {
      throw UnsupportedError('Blockbench integration is desktop-only.');
    }
    await Process.start(
      executable,
      [model],
      runInShell: false,
      mode: ProcessStartMode.detached,
    );
  }
}
