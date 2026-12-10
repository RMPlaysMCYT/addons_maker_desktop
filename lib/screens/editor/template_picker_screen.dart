import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../models/addon_tempate.dart';
import '../../services/template_generator.dart';

class TemplatePickerScreen extends StatefulWidget {
  const TemplatePickerScreen({
    super.key,
    required this.projectPath,
    required this.category,
    required this.onGenerated,
  });
  final String projectPath;
  final AddonCategory category;
  final ValueChanged<String> onGenerated;

  @override
  State<TemplatePickerScreen> createState() => _TemplatePickerScreenState();
}

class _TemplatePickerScreenState extends State<TemplatePickerScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identifier = TextEditingController();
  static final _namespacePattern = RegExp(r'^[a-z][a-z0-9_]*$');
  static final _identifierPattern = RegExp(
    r'^[a-z][a-z0-9_]*:[a-z][a-z0-9_]*$',
  );
  bool _loadingNamespace = true;
  String? _projectNamespace;
  final _displayName = TextEditingController();
  AddonTemplate? _selected;
  bool _working = false;
  String? _error;

  @override
  void dispose() {
    _identifier.dispose();
    _displayName.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    unawaited(_loadProjectNamespace());
  }

  Future<void> _loadProjectNamespace() async {
    final root = widget.projectPath;
    final namespace =
        await _readNamespace(p.join(root, '.addons-maker', 'project.json')) ??
        await _readNamespace(p.join(root, 'config.json'));
    if (!mounted) return;
    _projectNamespace = namespace;
    _syncIdentifier(_displayName.text);
    setState(() => _loadingNamespace = false);
  }

  void _syncIdentifier(String displayName) {
    final namespace = _projectNamespace;
    if (namespace == null) return;

    var name = displayName
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
        .replaceAll(RegExp(r'^_+|_+$'), '');

    if (name.isEmpty) {
      _identifier.clear();
      return;
    }

    if (RegExp(r'^[0-9]').hasMatch(name)) {
      name = 'content_$name';
    }

    _identifier.text = '$namespace:$name';
  }

  Future<String?> _readNamespace(String path) async {
    try {
      final metadata = jsonDecode(await File(path).readAsString());
      if (metadata is! Map) return null;
      final value = metadata['namespace'];
      if (value is! String) return null;
      final namespace = value.trim();
      if (namespace == 'minecraft' || !_namespacePattern.hasMatch(namespace)) {
        return null;
      }
      return namespace;
    } on FileSystemException {
      return null;
    } on FormatException {
      return null;
    }
  }

  Future<void> _create() async {
    if (_selected == null || !_formKey.currentState!.validate()) return;
    setState(() {
      _working = true;
      _error = null;
    });
    try {
      final result = await const TemplateGenerator().create(
        TemplateRequestfromUser(
          projectPath: widget.projectPath,
          template: _selected!,
          identifier: _identifier.text.trim(),
          displayName: _displayName.text.trim(),
        ),
      );
      if (!mounted) return;
      // widget.onGenerated(result.paths.first);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            result.isScaffold
                ? 'Created source scaffold. ${result.notes}'
                : 'Created ${_selected!.label}. Test in Minecraft.',
          ),
        ),
      );
      widget.onGenerated(result.paths.first);
    } catch (e) {
      if (mounted) setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _working = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final templates = AddonTemplate.values
        .where((t) => t.category == widget.category)
        .toList();
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  '${widget.category.name.toUpperCase()} TEMPLATES',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          RadioGroup<AddonTemplate>(
            groupValue: _selected,
            onChanged: (next) => setState(() => _selected = next),
            child: Column(
              children: [
                ...templates.map(
                  (template) => Card(
                    child: RadioListTile<AddonTemplate>(
                      title: Text(template.label),
                      subtitle: Text(
                        '${template.description}${template.requiresFollowUp ? '  • Scaffold' : ''}',
                      ),
                      value: template,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _identifier,
            enabled: !_loadingNamespace && !_working,
            readOnly: _projectNamespace != null,
            decoration: const InputDecoration(
              labelText: 'Content identifier',
              hintText: 'namespace:content_name',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final id = (value ?? '').trim();
              if (_projectNamespace != null && id.isEmpty) {
                return 'Enter a display name with an English letter or digit.';
              }
              return _identifierPattern.hasMatch(id) &&
                      !id.startsWith('minecraft:')
                  ? null
                  : 'Enter a custom identifier such as rm_vehicles:mini_truck.';
            },
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _displayName,
            enabled: !_working,
            onChanged: _syncIdentifier,
            decoration: const InputDecoration(
              labelText: 'Display name',
              border: OutlineInputBorder(),
            ),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _loadingNamespace || _working || _selected == null
                ? null
                : _create,
            icon: const Icon(Icons.add),
            label: Text(_working ? 'Creating...' : 'Create template'),
          ),
        ],
      ),
    );
  }
}
