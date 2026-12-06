import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettings extends ChangeNotifier {
  AppSettings._();
  static final instance = AppSettings._();
  static const fonts = [
    'JetBrainsMono',
    'JetBrainsMonoNL',
    'CascadiaMono',
    'FiraCode',
  ];
  static const accents = [
    0xFF366B52,
    0xFF2563EB,
    0xFF7C3AED,
    0xFFDB2777,
    0xFFDC2626,
    0xFFD97706,
    0xFF64748B,
  ];
  ThemeMode themeMode = ThemeMode.system;
  ThemeMode editorTheme = ThemeMode.system;
  String uiFont = 'Default';
  String editorFont = 'JetBrainsMono';
  double textScale = 1;
  double editorSize = 14;
  int accent = accents.first;
  bool wordWrap = false;
  SharedPreferences? _prefs;
  Future<void> _pending = Future.value();
  String? saveError;

  ThemeMode _mode(String? name) => ThemeMode.values.firstWhere(
    (v) => v.name == name,
    orElse: () => ThemeMode.system,
  );
  Future<void> load() async {
    try {
      final p = _prefs = await SharedPreferences.getInstance();
      themeMode = _mode(p.getString('appearance.theme'));
      editorTheme = _mode(p.getString('editor.theme'));
      final ui = p.getString('appearance.font');
      final editor = p.getString('editor.font');
      uiFont = fonts.contains(ui) ? ui! : 'Default';
      editorFont = [...fonts, 'Consolas'].contains(editor)
          ? editor!
          : 'JetBrainsMono';
      textScale = (p.getDouble('appearance.scale') ?? 1)
          .clamp(.8, 1.5)
          .toDouble();
      editorSize = (p.getDouble('editor.size') ?? 14).clamp(10, 32).toDouble();
      final color = p.getInt('appearance.accent');
      accent = accents.contains(color) ? color! : accents.first;
      wordWrap = p.getBool('editor.wrap') ?? false;
    } catch (e) {
      saveError = 'Unable to load preferences: $e';
    }
  }

  void update({
    ThemeMode? theme,
    ThemeMode? codeTheme,
    String? interfaceFont,
    String? codeFont,
    double? scale,
    double? size,
    int? color,
    bool? wrap,
  }) {
    themeMode = theme ?? themeMode;
    editorTheme = codeTheme ?? editorTheme;
    uiFont = interfaceFont ?? uiFont;
    editorFont = codeFont ?? editorFont;
    textScale = scale ?? textScale;
    editorSize = size ?? editorSize;
    accent = color ?? accent;
    wordWrap = wrap ?? wordWrap;
    notifyListeners();
    final values = <String, Object>{
      'appearance.theme': themeMode.name,
      'editor.theme': editorTheme.name,
      'appearance.font': uiFont,
      'editor.font': editorFont,
      'appearance.scale': textScale,
      'editor.size': editorSize,
      'appearance.accent': accent,
      'editor.wrap': wordWrap,
    };
    _pending = _pending.then((_) async {
      try {
        final p = _prefs ??= await SharedPreferences.getInstance();
        for (final entry in values.entries) {
          final v = entry.value;
          final ok = switch (v) {
            String s => await p.setString(entry.key, s),
            double d => await p.setDouble(entry.key, d),
            int i => await p.setInt(entry.key, i),
            bool b => await p.setBool(entry.key, b),
            _ => false,
          };
          if (!ok) throw StateError('Could not save ${entry.key}');
        }
        if (saveError != null) {
          saveError = null;
          notifyListeners();
        }
      } catch (e) {
        saveError = 'Unable to save preferences: $e';
        notifyListeners();
      }
    });
  }

  void reset() => update(
    theme: ThemeMode.system,
    codeTheme: ThemeMode.system,
    interfaceFont: 'Default',
    codeFont: 'JetBrainsMono',
    scale: 1,
    size: 14,
    color: accents.first,
    wrap: false,
  );
  bool editorIsDark(BuildContext context) =>
      editorTheme == ThemeMode.dark ||
      (editorTheme == ThemeMode.system &&
          Theme.of(context).brightness == Brightness.dark);
}
