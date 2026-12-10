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
  State<ExportScreen> createState() => _ExportScreenState();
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
    try {
      final uri = await FilePicker.pickDirectory(
        dialogTitle: 'Select export destination',
      );

      if (!mounted || uri == null) return;

      if (uri.scheme != 'file') {
        throw UnsupportedError('Only local filesystem folders are supported.');
      }

      final directory = uri.toFilePath();

      setState(() {
        _directoryController.text = directory;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Unable to select directory: $e')));
    }
  }

  Future<void> _exportProject() async {
    if (_exporting) return;

    if (!_includeBP && !_includeRP ||
        _fileNameController.text.trim().isEmpty ||
        _directoryController.text.trim().isEmpty) {
      await showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Export settings incomplete'),
          content: const Text(
            'Select at least one pack and enter a filename and destination.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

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

    setState(() => _exporting = true);
    try {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => _ExportStatusDialog(
          options: options,
          exporter: _exporter,
          openDirectory: _openDirectory,
        ),
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _openDirectory(String path) async {
    final ProcessResult result;

    if (Platform.isWindows) {
      result = await Process.run('explorer.exe', [path]);
    } else if (Platform.isMacOS) {
      result = await Process.run('open', [path]);
    } else if (Platform.isLinux) {
      result = await Process.run('xdg-open', [path]);
    } else {
      throw UnsupportedError('Unsupported desktop platform.');
    }

    // Windows Explorer can return a nonzero exit code
    // even when it successfully opens a window.
    if (!Platform.isWindows && result.exitCode != 0) {
      throw StateError('Unable to open destination folder.');
    }
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 10),
      child: Text(
        title,
        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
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
          constraints: const BoxConstraints(maxWidth: 780),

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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.projectName,
                              style: theme.textTheme.titleLarge,
                            ),

                            const SizedBox(height: 4),

                            const Text('Standard Bedrock Project'),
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
                  leading: const Icon(Icons.radio_button_checked),

                  title: const Text('Minecraft Add-On (.mcaddon)'),

                  subtitle: const Text('Combined Behavior and Resource Packs'),

                  trailing: const Icon(Icons.folder_zip_outlined),
                ),
              ),

              _sectionTitle('Included packs'),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Behavior Pack'),
                subtitle: const Text('Entities, blocks, items and scripts'),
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
                subtitle: const Text('Textures, models, sounds and animations'),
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
                  prefixIcon: Icon(Icons.description_outlined),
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
                        prefixIcon: Icon(Icons.folder_outlined),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  IconButton(
                    tooltip: 'Browse directory',
                    onPressed: _exporting ? null : _selectDirectory,
                    icon: const Icon(Icons.folder_open),
                  ),
                ],
              ),

              _sectionTitle('Export options'),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Validate pack manifests'),
                value: _validateManifests,
                onChanged: _exporting
                    ? null
                    : (value) {
                        setState(() {
                          _validateManifests = value ?? false;
                        });
                      },
              ),

              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Open folder after export'),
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

              SizedBox(
                height: 48,
                child: FilledButton.icon(
                  onPressed: _exporting || (!_includeBP && !_includeRP)
                      ? null
                      : _exportProject,
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Export Add-On'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Owns its progress state independently of the export settings screen.
class _ExportStatusDialog extends StatefulWidget {
  const _ExportStatusDialog({
    required this.options,
    required this.exporter,
    required this.openDirectory,
  });

  final ExportOptions options;
  final StandardBedrockExporter exporter;
  final Future<void> Function(String) openDirectory;

  @override
  State<_ExportStatusDialog> createState() => _ExportStatusDialogState();
}

class _ExportStatusDialogState extends State<_ExportStatusDialog> {
  bool _running = true;
  bool _openingFolder = false;
  double _progress = 0;
  String _status = 'Preparing export...';
  String? _exportedFile;
  String? _error;
  String? _folderWarning;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _runExport();
    });
  }

  Future<void> _runExport() async {
    try {
      final result = await widget.exporter.export(
        widget.options,
        onProgress: (progress, message) {
          if (!mounted) return;
          setState(() {
            _progress = progress.clamp(0.0, 1.0).toDouble();
            _status = message;
          });
        },
      );
      if (!mounted) return;
      setState(() {
        _exportedFile = result.path;
        _progress = 1;
        _status = 'Export completed successfully!';
      });
      if (widget.options.openFolderAfterExport) {
        await _openFolder();
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _status = 'Export failed';
      });
    } finally {
      if (mounted) setState(() => _running = false);
    }
  }

  Future<void> _openFolder() async {
    if (_openingFolder) return;
    setState(() {
      _openingFolder = true;
      _folderWarning = null;
    });
    try {
      await widget.openDirectory(widget.options.outputDirectory);
    } catch (error) {
      if (mounted) {
        setState(() => _folderWarning = 'Unable to open folder: $error');
      }
    } finally {
      if (mounted) setState(() => _openingFolder = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final busy = _running || _openingFolder;
    final succeeded = _exportedFile != null;

    return PopScope(
      canPop: !busy,
      child: AlertDialog(
        icon: Icon(
          _error != null
              ? Icons.error_outline
              : succeeded
              ? Icons.check_circle_outline
              : Icons.inventory_2_outlined,
          size: 42,
          color: _error != null
              ? theme.colorScheme.error
              : theme.colorScheme.primary,
        ),
        title: Text(
          _error != null
              ? 'Export failed'
              : succeeded
              ? 'Export completed'
              : 'Exporting add-on',
        ),
        content: SizedBox(
          width: 440,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  widget.options.projectName,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                LinearProgressIndicator(value: _progress),
                const SizedBox(height: 10),
                Text('${(_progress * 100).round()}% — $_status'),
                if (_exportedFile != null) ...[
                  const SizedBox(height: 16),
                  const Text('Exported file:'),
                  SelectableText(_exportedFile!),
                ],
                if (_error != null) ...[
                  const SizedBox(height: 16),
                  SelectableText(
                    _error!,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
                ],
                if (_folderWarning != null) ...[
                  const SizedBox(height: 12),
                  SelectableText(_folderWarning!),
                ],
                if (_openingFolder) ...[
                  const SizedBox(height: 12),
                  const Text('Opening destination folder...'),
                ],
              ],
            ),
          ),
        ),
        actions: [
          if (succeeded)
            OutlinedButton.icon(
              onPressed: busy ? null : _openFolder,
              icon: const Icon(Icons.folder_open),
              label: const Text('Open folder'),
            ),
          FilledButton(
            onPressed: busy ? null : () => Navigator.of(context).pop(),
            child: Text(_error != null ? 'Close' : 'Done'),
          ),
        ],
      ),
    );
  }
}
