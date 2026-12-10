import 'package:material_ui/material_ui.dart';

import '../services/desktop_tools_settings.dart';

import '../services/app_settings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final settings = AppSettings.instance;
  final desktop = DesktopToolsSettings.instance;
  int section = 0;
  static const sections = [
    'Appearance',
    'Code Editor',
    'Keyboard Shortcuts',
    'External Tools',
    'Framework Paths',
  ];
  static const icons = [
    Icons.palette_outlined,
    Icons.code,
    Icons.keyboard,
    Icons.open_in_new,
    Icons.terminal,
  ];

  Widget choice<T>(
    String label,
    T value,
    List<T> values,
    String Function(T) display,
    ValueChanged<T> change,
  ) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          isExpanded: true,
          value: value,
          items: values
              .map(
                (v) => DropdownMenuItem<T>(
                  value: v,
                  child: Text(display(v), overflow: TextOverflow.ellipsis),
                ),
              )
              .toList(),
          onChanged: (v) {
            if (v != null) change(v);
          },
        ),
      ),
    ),
  );
  String modeName(ThemeMode mode) => switch (mode) {
    ThemeMode.system => 'Follow system',
    ThemeMode.light => 'Light',
    ThemeMode.dark => 'Dark',
  };
  Widget heading(String title) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 8),
    child: Text(title, style: Theme.of(context).textTheme.titleLarge),
  );
  Widget slider(
    String title,
    double value,
    double min,
    double max,
    int divisions,
    String label,
    ValueChanged<double> change,
  ) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('$title: $label'),
      Slider(
        value: value,
        min: min,
        max: max,
        divisions: divisions,
        label: label,
        onChanged: change,
      ),
    ],
  );

  List<Widget> appearance() => [
    heading('Appearance'),
    const Text('Customize the application interface.'),
    choice(
      'Theme',
      settings.themeMode,
      ThemeMode.values,
      modeName,
      (v) => settings.update(theme: v),
    ),
    choice(
      'Interface font',
      settings.uiFont,
      ['Default', ...AppSettings.fonts],
      (v) => v,
      (v) => settings.update(interfaceFont: v),
    ),
    slider(
      'Interface text scale',
      settings.textScale,
      .8,
      1.5,
      14,
      '${(settings.textScale * 100).round()}%',
      (v) => settings.update(scale: v),
    ),
    const Text('Accent color'),
    Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final color in AppSettings.accents)
          IconButton(
            tooltip: '#${color.toRadixString(16).substring(2).toUpperCase()}',
            onPressed: () => settings.update(color: color),
            icon: CircleAvatar(
              backgroundColor: Color(color),
              child: settings.accent == color
                  ? const Icon(Icons.check, color: Colors.white)
                  : null,
            ),
          ),
      ],
    ),
    const SizedBox(height: 12),
    Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Project Workspace',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const Text('Manage your Minecraft add-ons.'),
            const SizedBox(height: 8),
            const FilledButton(onPressed: null, child: Text('Example button')),
          ],
        ),
      ),
    ),
  ];
  List<Widget> editor() => [
    heading('Code Editor'),
    choice(
      'Editor font',
      settings.editorFont,
      [...AppSettings.fonts, 'Consolas'],
      (v) => v,
      (v) => settings.update(codeFont: v),
    ),
    slider(
      'Editor font size',
      settings.editorSize,
      10,
      32,
      22,
      '${settings.editorSize.round()} px',
      (v) => settings.update(size: v),
    ),
    choice(
      'Editor theme',
      settings.editorTheme,
      ThemeMode.values,
      (v) => v == ThemeMode.system ? 'Follow application' : modeName(v),
      (v) => settings.update(codeTheme: v),
    ),
    SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Word wrap'),
      value: settings.wordWrap,
      onChanged: (v) => settings.update(wrap: v),
    ),
    const SizedBox(height: 12),
    Container(
      padding: const EdgeInsets.all(16),
      color: settings.editorIsDark(context)
          ? const Color(0xFF252526)
          : const Color(0xFFF8F8F4),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Text(
          '''{
            "format_version": "1.21.80",
            "minecraft:item": {
              "description": {
                "identifier": "myaddon:custom_item"
              }
            }
          }''',
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontFamily: settings.editorFont,
            fontSize: settings.editorSize,
            color: settings.editorIsDark(context)
                ? const Color(0xFFD4D4D4)
                : const Color(0xFF28323A),
          ),
        ),
      ),
    ),
  ];
  List<Widget> shortcuts() => [
    heading('Keyboard Shortcuts'),
    const Text('Choose a shortcut preset for each workspace command.'),
    for (final action in DesktopAction.values)
      ListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(DesktopToolsSettings.labels[action]!),
        trailing: DropdownButton<int>(
          value: desktop.selected(action),
          onChanged: !desktop.loaded || desktop.busy
              ? null
              : (value) {
                  if (value != null) desktop.setBinding(action, value);
                },
          items: [
            for (
              var i = 0;
              i < DesktopToolsSettings.options[action]!.length;
              i++
            )
              DropdownMenuItem(
                value: i,
                child: Text(DesktopToolsSettings.options[action]![i].label),
              ),
          ],
        ),
      ),
    const Text('Autocomplete: Ctrl + Space (existing editor shortcut).'),
    const SizedBox(height: 12),
    Align(
      alignment: Alignment.centerLeft,
      child: OutlinedButton(
        onPressed: !desktop.loaded || desktop.busy
            ? null
            : desktop.resetBindings,
        child: const Text('Reset keyboard shortcuts'),
      ),
    ),
    if (desktop.error != null)
      Text(
        desktop.error!,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
  ];

  Future<void> _configureBlockbench() async {
    var value = desktop.blockbenchPath;
    final path = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Blockbench path'),
        content: TextFormField(
          initialValue: value,
          autofocus: true,
          onChanged: (text) => value = text,
          decoration: const InputDecoration(
            labelText: 'Absolute executable or macOS .app path',
            hintText: 'Leave empty for automatic detection',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(value),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (path != null && mounted) await desktop.setBlockbenchPath(path);
  }

  List<Widget> externalTools() => [
    heading('External Tools'),
    const Text(
      'Use a separately installed Blockbench for Bedrock geometry and Blockbench project files.',
    ),
    ListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Blockbench'),
      subtitle: Text(
        desktop.blockbenchPath.isEmpty
            ? 'Automatic detection'
            : desktop.blockbenchPath,
      ),
      trailing: OutlinedButton(
        onPressed: !desktop.loaded || desktop.busy
            ? null
            : _configureBlockbench,
        child: const Text('Configure'),
      ),
    ),
    SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('Open geometry files in Blockbench by default'),
      subtitle: const Text(
        'Disable to open geometry as JSON. .bbmodel files always use Blockbench.',
      ),
      value: desktop.openModelsExternally,
      onChanged: !desktop.loaded || desktop.busy
          ? null
          : desktop.setOpenModelsExternally,
    ),
    const Text(
      'Windows: Blockbench.exe. Linux: executable or AppImage. macOS: Blockbench.app. A blank path uses platform defaults.',
    ),
    if (desktop.error != null)
      Text(
        desktop.error!,
        style: TextStyle(color: Theme.of(context).colorScheme.error),
      ),
  ];

  List<Widget> frameworks() => [
    heading('Framework Paths — Coming soon'),
    const Text(
      'External compiler configuration will be enabled when framework export pipelines are ready.',
    ),
    for (final name in [
      'Deno executable',
      'Dash compiler',
      'Regolith CLI',
      'Anvil CLI',
    ])
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: TextField(
          enabled: false,
          decoration: InputDecoration(
            labelText: name,
            hintText: 'Not configured',
            border: const OutlineInputBorder(),
            suffixIcon: const Icon(Icons.folder_open),
          ),
        ),
      ),
    const OutlinedButton(
      onPressed: null,
      child: Text('Detect installed frameworks'),
    ),
    const Text('Standard Bedrock does not require an external CLI.'),
  ];
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([settings, desktop]),
    builder: (context, _) => Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 760 * settings.textScale;
          final content = ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (section == 0)
                ...appearance()
              else if (section == 1)
                ...editor()
              else if (section == 2)
                ...shortcuts()
              else if (section == 3)
                ...externalTools()
              else
                ...frameworks(),
              const SizedBox(height: 24),
              if (settings.saveError != null)
                Text(
                  settings.saveError!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              if (section == 0 || section == 1)
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton(
                    onPressed: settings.reset,
                    child: const Text('Reset appearance and editor defaults'),
                  ),
                ),
            ],
          );
          if (!wide) {
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: choice(
                    'Section',
                    section,
                    List<int>.generate(sections.length, (i) => i),
                    (v) => sections[v],
                    (v) => setState(() => section = v),
                  ),
                ),
                Expanded(child: content),
              ],
            );
          }
          return Row(
            children: [
              SizedBox(
                width: 240 * settings.textScale,
                child: ListView(
                  padding: const EdgeInsets.all(8),
                  children: [
                    for (var i = 0; i < sections.length; i++)
                      ListTile(
                        leading: Icon(icons[i]),
                        title: Text(sections[i]),
                        selected: section == i,
                        onTap: () => setState(() => section = i),
                      ),
                  ],
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(child: content),
            ],
          );
        },
      ),
    ),
  );
}
