import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DesktopAction { save, closeTab, nextTab, previousTab, overview, export }

class DesktopBinding {
  const DesktopBinding(
    this.key,
    this.keyLabel, {
    this.shift = false,
    this.alt = false,
    this.alwaysControl = false,
  });

  final LogicalKeyboardKey key;
  final String keyLabel;
  final bool shift, alt, alwaysControl;

  bool get _useCommand => Platform.isMacOS && !alwaysControl;
  String get label => [
    _useCommand ? 'Cmd' : 'Ctrl',
    if (shift) 'Shift',
    if (alt) Platform.isMacOS ? 'Option' : 'Alt',
    keyLabel,
  ].join(' + ');

  SingleActivator get activator => SingleActivator(
    key,
    control: !_useCommand,
    meta: _useCommand,
    shift: shift,
    alt: alt,
    includeRepeats: false,
  );
}

class DesktopToolsSettings extends ChangeNotifier {
  DesktopToolsSettings._() {
    ready = _load();
  }
  static final instance = DesktopToolsSettings._();
  late final Future<void> ready;
  final _choices = <DesktopAction, int>{};
  String _blockbenchPath = '';
  String get blockbenchPath => _blockbenchPath;
  bool openModelsExternally = true;
  bool busy = false;
  bool loaded = false;
  String? error;

  static const labels = {
    DesktopAction.save: 'Save current file',
    DesktopAction.closeTab: 'Close current tab',
    DesktopAction.nextTab: 'Next tab',
    DesktopAction.previousTab: 'Previous tab',
    DesktopAction.overview: 'Project overview',
    DesktopAction.export: 'Export project',
  };
  // Deliberately non-overlapping presets; no collision with Ctrl+Space.
  static const options = <DesktopAction, List<DesktopBinding>>{
    DesktopAction.save: [
      DesktopBinding(LogicalKeyboardKey.keyS, 'S'),
      DesktopBinding(LogicalKeyboardKey.keyS, 'S', alt: true),
    ],
    DesktopAction.closeTab: [
      DesktopBinding(LogicalKeyboardKey.keyW, 'W'),
      DesktopBinding(LogicalKeyboardKey.keyW, 'W', alt: true),
    ],
    DesktopAction.nextTab: [
      DesktopBinding(LogicalKeyboardKey.tab, 'Tab', alwaysControl: true),
      DesktopBinding(
        LogicalKeyboardKey.pageDown,
        'Page Down',
        alwaysControl: true,
      ),
    ],
    DesktopAction.previousTab: [
      DesktopBinding(
        LogicalKeyboardKey.tab,
        'Tab',
        shift: true,
        alwaysControl: true,
      ),
      DesktopBinding(LogicalKeyboardKey.pageUp, 'Page Up', alwaysControl: true),
    ],
    DesktopAction.overview: [
      DesktopBinding(LogicalKeyboardKey.keyH, 'H', shift: true),
      DesktopBinding(LogicalKeyboardKey.keyH, 'H', alt: true),
    ],
    DesktopAction.export: [
      DesktopBinding(LogicalKeyboardKey.keyE, 'E', shift: true),
      DesktopBinding(LogicalKeyboardKey.keyE, 'E', alt: true),
    ],
  };

  int selected(DesktopAction action) => _choices[action] ?? 0;
  DesktopBinding binding(DesktopAction action) =>
      options[action]![selected(action)];
  String _key(DesktopAction action) => 'desktop.shortcut.${action.name}';

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      for (final action in DesktopAction.values) {
        final index = prefs.getInt(_key(action)) ?? 0;
        _choices[action] = index >= 0 && index < options[action]!.length
            ? index
            : 0;
      }
      _blockbenchPath = prefs.getString('desktop.blockbenchPath') ?? '';
      openModelsExternally =
          prefs.getBool('desktop.openModelsExternally') ?? true;
    } catch (e) {
      error = 'Could not load desktop settings: $e';
    } finally {
      loaded = true;
      notifyListeners();
    }
  }

  Future<void> _write(
    Future<void> Function(SharedPreferences) operation,
  ) async {
    await ready;
    if (busy) return;
    busy = true;
    error = null;
    notifyListeners();
    try {
      await operation(await SharedPreferences.getInstance());
    } catch (e) {
      error = 'Could not save desktop settings: $e';
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  Future<void> setBinding(DesktopAction action, int index) async {
    if (index < 0 || index >= options[action]!.length) return;
    await _write((prefs) async {
      if (!await prefs.setInt(_key(action), index)) {
        throw StateError('Preference write failed');
      }
      _choices[action] = index;
    });
  }

  Future<void> resetBindings() => _write((prefs) async {
    for (final action in DesktopAction.values) {
      if (!await prefs.setInt(_key(action), 0)) {
        throw StateError('Preference write failed');
      }
      _choices[action] = 0;
    }
  });

  Future<void> setBlockbenchPath(String value) => _write((prefs) async {
    final path = value.trim();
    if (!await prefs.setString('desktop.blockbenchPath', path)) {
      throw StateError('Preference write failed');
    }
    _blockbenchPath = path;
  });

  Future<void> setOpenModelsExternally(bool value) => _write((prefs) async {
    if (!await prefs.setBool('desktop.openModelsExternally', value)) {
      throw StateError('Preference write failed');
    }
    openModelsExternally = value;
  });
}

/// Wrap EditorScreen's existing widget tree with this, passing its real save
/// callback. Do not read the file from disk to implement Save.
class DesktopSaveShortcuts extends StatelessWidget {
  const DesktopSaveShortcuts({
    super.key,
    required this.onSave,
    required this.child,
  });
  final VoidCallback onSave;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final settings = DesktopToolsSettings.instance;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) => CallbackShortcuts(
        bindings: {settings.binding(DesktopAction.save).activator: onSave},
        child: child,
      ),
    );
  }
}
