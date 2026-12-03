import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path/path.dart' as p;

import '../../models/export_options.dart';
import '../../services/export/standard_bedrock_exporter.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({
    super.key,
    required this.projectName,
    required this.projectPath,
    this.behaviorPackPath,
    this.resourcePackPath,
  });

  final String projectName;
  final String projectPath;

  final String? behaviorPackPath;
  final String? resourcePackPath;

  @override
  State<ExportScreen> createState() =>
      _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  final _exporter = const StandardBedrockExporter();

  late final TextEditingController _fileNameController;
  late final TextEditingController _directoryController;

  bool _includeBP = true;
  bool _includeRP = true;
  bool _validateManifests = true;
  bool _openFolder = true;

  bool _exporting = false;

  double _progress = 0;
  String _status = 'Ready to export';

  String? _exportedFile;
  String? _error;

  @override
  void initState() {
    super.initState();

    _fileNameController = TextEditingController(
      text: widget.projectName.replaceAll(' ', '_'),
    );

    _directoryController = TextEditingController(
      text: p.join(widget.projectPath, 'exports'),
    );
  }

  @override
  void dispose() {
    _fileNameController.dispose();
    _directoryController.dispose();
    super.dispose();
  }

  Future<void> _selectDirectory() async {
    final selected = await FilePicker.getDirectoryPath(
      dialogTitle: 'Select export destination',
    );

    if (!mounted || selected == null) return;

    setState(() {
      _directoryController.text = selected;
    });
  }

  Future<void> _exportProject() async {
    if (_exporting) return;

    if (!_includeBP && !_includeRP) {
      setState(() {
        _error = 'Select at least one pack.';
      });
      return;
    }

    if (_fileNameController.text.trim().isEmpty ||
        _directoryController.text.trim().isEmpty) {
      setState(() {
        _error = 'Enter a filename and destination.';
      });
      return;
    }

    setState(() {
      _exporting = true;
      _progress = 0;
      _error = null;
      _exportedFile = null;
      _status = 'Preparing export...';
    });

    final options = ExportOptions(
      projectName: widget.projectName,
      projectPath: widget.projectPath,
      outputDirectory: _directoryController.text.trim(),
      fileName: _fileNameController.text.trim(),
      includeBehaviorPack: _includeBP,
      includeResourcePack: _includeRP,
      validateManifests: _validateManifests,
      openFolderAfterExport: _openFolder,
      behaviorPackPath: widget.behaviorPackPath,
      resourcePackPath: widget.resourcePackPath,
    );

    try {
      final result = await _exporter.export(
        options,
        onProgress: (progress, message) {
          if (!mounted) return;

          setState(() {
            _progress = progress;
            _status = message;
          });
        },
      );

      if (!mounted) return;

      setState(() {
        _exportedFile = result.path;
        _progress = 1;
        _status = 'Export completed!';
      });

      if (options.openFolderAfterExport) {
        try {
          await _openDirectory(
            options.outputDirectory,
          );
        } catch (error) {
          if (!mounted) return;

          setState(() {
            _status =
                'Export completed, but unable to open folder.';
          });
        }
      }
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _error = error.toString();
        _status = 'Export failed';
      });
    } finally {
      if (mounted) {
        setState(() {
          _exporting = false;
        });
      }
    }
  }

  Future<void> _openDirectory(String path) async {
    final ProcessResult result;

    if (Platform.isWindows) {
      result = await Process.run(
        'explorer.exe',
        [path],
      );
    } else if (Platform.isMacOS) {
      result = await Process.run(
        'open',
        [path],
      );
    } else if (Platform.isLinux) {
      result = await Process.run(
        'xdg-open',
        [path],
      );
    } else {
      throw UnsupportedError(
        'Unsupported desktop platform.',
      );
    }

    // Windows Explorer can return a nonzero exit code
    // even when it successfully opens a window.
    if (!Platform.isWindows && result.exitCode != 0) {
      throw StateError(
        'Unable to open destination folder.',
      );
    }
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 10,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Export Project'),
        automaticallyImplyLeading: !_exporting,
      ),

      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 780,
          ),

          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(
                        Icons.inventory_2_outlined,
                        size: 42,
                        color: theme.colorScheme.primary,
                      ),

                      const SizedBox(width: 16),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.projectName,
                              style:
                                  theme.textTheme.titleLarge,
                            ),

                            const SizedBox(height: 4),

                            const Text(
                              'Standard Bedrock Project',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              _sectionTitle('Export format'),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.radio_button_checked,
                  ),

                  title: const Text(
                    'Minecraft Add-On (.mcaddon)',
                  ),

                  subtitle: const Text(
                    'Combined Behavior and Resource Packs',
                  ),

                  trailing: const Icon(
                    Icons.folder_zip_outlined,
                  ),
                ),
              ),

              _sectionTitle('Included packs'),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Behavior Pack'),
                subtitle: const Text(
                  'Entities, blocks, items and scripts',
                ),
                value: _includeBP,
                onChanged: _exporting
                    ? null
                    : (value) {
                        setState(() {
                          _includeBP = value ?? false;
                        });
                      },
              ),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Resource Pack'),
                subtitle: const Text(
                  'Textures, models, sounds and animations',
                ),
                value: _includeRP,
                onChanged: _exporting
                    ? null
                    : (value) {
                        setState(() {
                          _includeRP = value ?? false;
                        });
                      },
              ),

              const Divider(),

              _sectionTitle('Output filename'),

              TextField(
                controller: _fileNameController,
                enabled: !_exporting,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  suffixText: '.mcaddon',
                  prefixIcon: Icon(
                    Icons.description_outlined,
                  ),
                ),
              ),

              _sectionTitle('Destination folder'),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _directoryController,
                      enabled: !_exporting,
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(
                          Icons.folder_outlined,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  IconButton(
                    tooltip: 'Browse directory',
                    onPressed: _exporting
                        ? null
                        : _selectDirectory,
                    icon: const Icon(
                      Icons.folder_open,
                    ),
                  ),
                ],
              ),

              _sectionTitle('Export options'),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Validate pack manifests',
                ),
                value: _validateManifests,
                onChanged: _exporting
                    ? null
                    : (value) {
                        setState(() {
                          _validateManifests =
                              value ?? false;
                        });
                      },
              ),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Open folder after export',
                ),
                value: _openFolder,
                onChanged: _exporting
                    ? null
                    : (value) {
                        setState(() {
                          _openFolder = value ?? false;
                        });
                      },
              ),

              const SizedBox(height: 20),

              if (_exporting || _progress > 0) ...[
                LinearProgressIndicator(
                  value: _progress,
                ),

                const SizedBox(height: 8),

                Text(
                  '${(_progress * 100).round()}% — $_status',
                ),

                const SizedBox(height: 16),
              ],

              if (_error != null)
                Card(
                  color: theme.colorScheme.errorContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      _error!,
                      style: TextStyle(
                        color: theme.colorScheme
                            .onErrorContainer,
                      ),
                    ),
                  ),
                ),

              if (_exportedFile != null)
                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: const Text(
                      'Export successful',
                    ),
                    subtitle: SelectableText(
                      _exportedFile!,
                    ),
                  ),
                ),

              const SizedBox(height: 16),

              SizedBox(
                height: 48,
                child: FilledButton.icon(
                  onPressed: _exporting ||
                          (!_includeBP && !_includeRP)
                      ? null
                      : _exportProject,

                  icon: _exporting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(
                          Icons.inventory_2_outlined,
                        ),

                  label: Text(
                    _exporting
                        ? 'Exporting...'
                        : 'Export Add-On',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}