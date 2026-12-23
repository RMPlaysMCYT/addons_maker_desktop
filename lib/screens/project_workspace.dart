import 'dart:io';

import 'package:addons_maker_desktop/models/addon_tempate.dart';
import 'package:addons_maker_desktop/screens/editor/template_picker_screen.dart';
import 'package:addons_maker_desktop/screens/export_screen.dart';
import 'package:addons_maker_desktop/services/blockbench_launcher.dart';
import 'package:addons_maker_desktop/services/desktop_tools_settings.dart';
import 'package:forui/forui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import 'project_overview.dart';
import 'editor_screen.dart';

class ProjectWorkspaceScreen extends StatefulWidget {
  const ProjectWorkspaceScreen({super.key, required this.projectPath});

  final String projectPath;

  @override
  State<ProjectWorkspaceScreen> createState() => _ProjectWorkspaceScreenState();
}

class _ProjectWorkspaceScreenState extends State<ProjectWorkspaceScreen> {
  final desktop = DesktopToolsSettings.instance;
  final Set<String> _launchingModels = {};
  final List<String> _openTabs = [];
  final _editorMessengerKey = GlobalKey<ScaffoldMessengerState>();
  String? _activeFile;
  AddonCategory? _selectedCategory;

  Future<void> _openExternalModel(String file) async {
    if (_launchingModels.contains(file)) return;
    if (_openTabs.contains(file)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Save and close the JSON tab before opening this model in Blockbench.',
          ),
        ),
      );
      return;
    }
    _launchingModels.add(file);
    try {
      await BlockbenchLauncher.open(file);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Blockbench: $error')));
    } finally {
      _launchingModels.remove(file);
    }
  }

  Future<void> _createProjectFile(String root) async {
    var input = '';
    final relativePath = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('New project file'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            labelText: 'Path relative to the project',
            hintText: 'BP/items/example.json',
          ),
          onChanged: (value) => input = value,
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(input.trim()),
            child: const Text('Create'),
          ),
        ],
      ),
    );

    if (!mounted || relativePath == null || relativePath.isEmpty) return;

    try {
      final path = p.normalize(p.join(root, relativePath));
      if (p.isAbsolute(relativePath) || !p.isWithin(root, path)) {
        throw const FormatException('Enter a path inside the project folder.');
      }

      final projectDirectory = await Directory(root).resolveSymbolicLinks();
      final parent = await Directory(p.dirname(path)).resolveSymbolicLinks();
      if (!p.equals(projectDirectory, parent) &&
          !p.isWithin(projectDirectory, parent)) {
        throw const FormatException('Choose a folder inside the project.');
      }

      await File(path).create(exclusive: true);
      if (mounted) await _openFileTab(path);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not create file: $error')));
    }
  }

  Future<void> _openSelectedFile(String file) async {
    await desktop.ready;
    if (!mounted) return;
    if (BlockbenchLauncher.isModel(file) &&
        (!BlockbenchLauncher.isGeometry(file) ||
            desktop.openModelsExternally)) {
      await _openExternalModel(file);
    } else {
      await _openFileTab(file);
    }
  }

  void _cycleTab(int direction) {
    if (_openTabs.isEmpty) return;
    final current = _openTabs.indexOf(_activeFile ?? '');
    final next = current < 0
        ? (direction > 0 ? 0 : _openTabs.length - 1)
        : (current + direction) % _openTabs.length;
    _selectTab(_openTabs[next]);
  }

  void _exportProject() {
    final root = p.normalize(p.absolute(widget.projectPath));
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            ExportScreen(projectName: p.basename(root), projectPath: root),
      ),
    );
  }

  void _showEditorSnackBar(String message) {
    final messenger = _editorMessengerKey.currentState;

    messenger?.hideCurrentSnackBar();

    messenger?.showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        showCloseIcon: true,
      ),
    );
  }

  bool _navigationPending = false;

  Future<bool> _confirmLeaveActive() async {
    if (_activeFile == null) return true;
    if (_navigationPending) return false;
    _navigationPending = true;
    try {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Leave current editor?'),
          content: const Text(
            'The current editor may have unsaved changes. Cancel and save first if needed.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: const Text('Continue'),
            ),
          ],
        ),
      );
      return mounted && confirmed == true;
    } finally {
      _navigationPending = false;
    }
  }

  Future<void> _openFileTab(String file) async {
    if (_activeFile != file && !await _confirmLeaveActive()) return;
    if (!mounted) return;
    setState(() {
      _selectedCategory = null;
      if (!_openTabs.contains(file)) {
        _openTabs.add(file);
      }
      _activeFile = file;
    });
  }

  Future<void> _selectTab(String file) async {
    if (!_openTabs.contains(file) || _activeFile == file) return;
    if (!await _confirmLeaveActive() || !mounted) return;
    if (!_openTabs.contains(file)) return;
    setState(() {
      _selectedCategory = null;
      _activeFile = file;
    });
  }

  Future<void> _closeTab(String file) async {
    if (_activeFile == file && !await _confirmLeaveActive()) return;
    if (!mounted) return;
    final closedIndex = _openTabs.indexOf(file);
    if (closedIndex == -1) return;

    setState(() {
      _openTabs.removeAt(closedIndex);
      if (_activeFile == file) {
        if (_openTabs.isEmpty) {
          _activeFile = null;
        } else {
          final nextIndex = closedIndex >= _openTabs.length
              ? _openTabs.length - 1
              : closedIndex;
          _activeFile = _openTabs[nextIndex];
        }
      }
    });
  }

  Future<void> _showOverview() async {
    if (!await _confirmLeaveActive() || !mounted) return;
    setState(() {
      _activeFile = null;
      _selectedCategory = null;
    });
  }

Future<void> _openCategory(String name) async {
  final category = switch (name) {
    'Blocks' => AddonCategory.blocks,
    'Items' => AddonCategory.items,
    'Entities' => AddonCategory.entities,
    _ => null,
  };

  if (category == null) {
    _showEditorSnackBar('$name is not implemented yet');
    return;
  }

  if (!await _confirmLeaveActive() || !mounted) return;

  setState(() {
    _selectedCategory = category;
    _activeFile = null;
  });
}

  @override
  Widget build(BuildContext context) {
    final root = p.normalize(p.absolute(widget.projectPath));

    return ListenableBuilder(
      listenable: desktop,
      builder: (context, _) => CallbackShortcuts(
        bindings: {
          desktop.binding(DesktopAction.closeTab).activator: () {
            final file = _activeFile;
            if (file != null) _closeTab(file);
          },
          desktop.binding(DesktopAction.nextTab).activator: () => _cycleTab(1),
          desktop.binding(DesktopAction.previousTab).activator: () =>
              _cycleTab(-1),
          desktop.binding(DesktopAction.overview).activator: _showOverview,
          desktop.binding(DesktopAction.export).activator: _exportProject,
        },
        child: Focus(
          autofocus: true,
          skipTraversal: true,
          child: _buildWorkspace(root),
        ),
      ),
    );
  }

  Widget _buildWorkspace(String root) {
    return Scaffold(
      appBar: AppBar(
        title: Text(p.basename(root)),
        actions: [
          IconButton(
            tooltip: 'Project overview',
            icon: const Icon(Icons.home_outlined),
            onPressed: _showOverview,
          ),
          IconButton(
            tooltip: 'Export Project',
            icon: const Icon(Icons.file_upload_outlined),
            onPressed: _exportProject,
          ),
        ],
      ),

      body: Row(
        children: [
          SizedBox(
            width: 280,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(12),
                  child: Text(
                    'EXPLORER',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: FButton(
                        child: Icon(Icons.add),
                        onPress: () => _createProjectFile(root),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(12),
                      child: FButton(
                        child: Icon(Icons.arrow_back),
                        onPress: () {},
                      ),
                    ),
                  ],
                ),
                const Divider(height: 1),
                Expanded(
                  child: ListView(
                    children: [
                      ProjectTreeNode(
                        path: root,
                        depth: 0,
                        selectedFile: _activeFile,
                        onFileSelected: _openSelectedFile,
                        onOpenModel: _openExternalModel,
                        onOpenRaw: _openFileTab,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const VerticalDivider(width: 1),

          Expanded(
            child: ScaffoldMessenger(
              key: _editorMessengerKey,
              child: Scaffold(
                body: Column(
                  children: [
                    // Tab bar
                    SizedBox(
                      height:
                          42.0 *
                          MediaQuery.textScalerOf(context)
                              .scale(1)
                              .clamp(1.0, 2.0),
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          // Project Overview tab
                          TextButton.icon(
                            onPressed: _showOverview,
                            icon: const Icon(Icons.home_outlined, size: 16),
                            label: const Text('Overview'),
                          ),

                          for (final file in _openTabs)
                            Container(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 2,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _activeFile == file
                                    ? Theme.of(context)
                                          .colorScheme
                                          .surfaceContainerHigh
                                    : null,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TextButton(
                                    onPressed: () => _selectTab(file),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.description_outlined,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(p.basename(file)),
                                      ],
                                    ),
                                  ),

                                  IconButton(
                                    tooltip: 'Close tab',
                                    icon: const Icon(Icons.close, size: 15),
                                    onPressed: () => _closeTab(file),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),

                    const Divider(height: 1),

                    // Active editor or Project Overview
                    Expanded(
                      child: _activeFile != null
                          ? EditorScreen(
                              key: ValueKey(_activeFile),
                              projectPath: root,
                              filePath: _activeFile!,
                            )
                          : _selectedCategory != null
                          ? TemplatePickerScreen(
                              key: ValueKey((root, _selectedCategory)),
                              projectPath: root,
                              category: _selectedCategory!,
                              onGenerated: _openSelectedFile,
                            )
                          : ProjectOverview(
                              projectPath: root,
                              onCategorySelected: _openCategory,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectTreeNode extends StatelessWidget {
  const ProjectTreeNode({
    super.key,
    required this.path,
    required this.depth,
    required this.onFileSelected,
    required this.onOpenModel,
    required this.onOpenRaw,
    this.selectedFile,
  });
  final String path;
  final int depth;
  final String? selectedFile;
  final ValueChanged<String> onFileSelected;
  final ValueChanged<String> onOpenModel;
  final ValueChanged<String> onOpenRaw;

  static const editableExtenstions = {
    '.json',
    '.jsonc',
    '.js',
    '.ts',
    '.py',
    '.mcfunction',
    '.lang',
    '.txt',
    '.md',
    '.yaml',
    '.yml',
  };
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<FileSystemEntity>>(
      future: _readDirectory(path),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Padding(
            padding: EdgeInsets.all(8),
            child: Text('Cannot read directory'),
          );
        }

        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.all(8),
            child: LinearProgressIndicator(),
          );
        }

        return ExpansionTile(
          initiallyExpanded: depth == 0,
          tilePadding: EdgeInsets.only(left: 4.0 + depth * 10, right: 8),
          leading: const Icon(Icons.folder, size: 18),
          title: Text(
            p.basename(path),
            style: const TextStyle(fontSize: 13),
            overflow: TextOverflow.ellipsis,
          ),
          childrenPadding: EdgeInsets.zero,
          children: [
            for (final entry in snapshot.data!)
              if (entry is Directory)
                ProjectTreeNode(
                  key: ValueKey(entry.path),
                  path: entry.path,
                  depth: depth + 1,
                  selectedFile: selectedFile,
                  onFileSelected: onFileSelected,
                  onOpenModel: onOpenModel,
                  onOpenRaw: onOpenRaw,
                )
              else if (entry is File)
                ListTile(
                  dense: true,
                  minTileHeight:
                      30.0 *
                      MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0),
                  contentPadding: EdgeInsets.only(
                    left: 24.0 + depth * 10,
                    right: 8,
                  ),
                  leading: Icon(
                    BlockbenchLauncher.isModel(entry.path)
                        ? Icons.view_in_ar_outlined
                        : Icons.description_outlined,
                    size: 16,
                  ),
                  trailing: BlockbenchLauncher.isGeometry(entry.path)
                      ? PopupMenuButton<String>(
                          tooltip: 'Open model with',
                          onSelected: (choice) {
                            if (choice == 'model') {
                              onOpenModel(entry.path);
                            } else {
                              onOpenRaw(entry.path);
                            }
                          },
                          itemBuilder: (_) => const [
                            PopupMenuItem(
                              value: 'model',
                              child: Text('Open in Blockbench'),
                            ),
                            PopupMenuItem(
                              value: 'raw',
                              child: Text('Open as JSON'),
                            ),
                          ],
                        )
                      : null,
                  title: Text(
                    p.basename(entry.path),
                    style: const TextStyle(fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                  selected: selectedFile == entry.path,
                  onTap: () {
                    if (BlockbenchLauncher.isModel(entry.path) ||
                        editableExtenstions.contains(
                          p.extension(entry.path).toLowerCase(),
                        )) {
                      onFileSelected(entry.path);
                    }
                  },
                ),
          ],
        );
      },
    );
  }

  Future<List<FileSystemEntity>> _readDirectory(String directory) async {
    final entries = await Directory(directory)
        .list(followLinks: false)
        .where((entry) => entry is! Link)
        .toList();

    entries.sort((a, b) {
      if (a is Directory && b is! Directory) {
        return -1;
      }
      if (a is! Directory && b is Directory) {
        return 1;
      }
      return p
          .basename(a.path)
          .toLowerCase()
          .compareTo(p.basename(b.path).toLowerCase());
    });
    return entries;
  }
}
