import 'package:addons_maker_desktop/services/bedrock_schema/schema_completion_service.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_loader.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_registry.dart';
import 'package:material_ui/material_ui.dart';
import 'package:re_editor/re_editor.dart';
import 'package:flutter/services.dart';

class RawEditorScreen extends StatefulWidget {
  const RawEditorScreen({
    super.key,
    required this.controller,
    required this.filePath,
  });

  final CodeLineEditingController controller;
  final String filePath;

  @override
  State<RawEditorScreen> createState() => _RawEditorScreenState();
}

class _RawEditorScreenState extends State<RawEditorScreen> {
  List<CodePrompt> _prompts = [];
  String _schemaStatus = 'Detecting schema...';
  final FocusNode _editorFocusNode = FocusNode(debugLabel: 'BedrockRawEditor');

  @override
  void initState() {
    super.initState();
    _loadSchema();
  }

  @override
  void didUpdateWidget(covariant RawEditorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.filePath != widget.filePath) {
      _loadSchema();
    }
  }

  @override
  void dispose() {
    _editorFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadSchema() async {
    final requestedFile = widget.filePath;
    final schemaPath = BedrockSchemaRegistry.find(requestedFile);

    if (schemaPath == null) {
      setState(() {
        _prompts = [];
        _schemaStatus = 'No Bedrock schema mapped';
      });
      return;
    }

    setState(() {
      _prompts = [];
      _schemaStatus = 'Loading $schemaPath...';
    });

    try {
      final schema = await BedrockSchemaLoader.instance.load(schemaPath);

      final prompts = const BedrockSchemaCompletionService().getPrompts(schema);

      if (!mounted || widget.filePath != requestedFile) {
        return;
      }

      setState(() {
        _prompts = prompts;
        _schemaStatus = 'Bedrock 1.21.80 · ${prompts.length} suggestions';
      });
    } catch (error) {
      if (!mounted || widget.filePath != requestedFile) {
        return;
      }

      setState(() {
        _prompts = [];
        _schemaStatus = 'Schema load failed: $error';
      });
    }
  }

  Future<void> _showManualCompletions() async {
    if (_prompts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No schema suggestions available.')),
      );
      return;
    }

    final controller = widget.controller;
    final selection = controller.selection;

    if (!selection.isCollapsed) return;

    final lines = controller.text.replaceAll('\r\n', '\n').split('\n');

    final lineIndex = selection.extentIndex;

    if (lineIndex < 0 || lineIndex >= lines.length) {
      return;
    }

    final offset = selection.extentOffset.clamp(0, lines[lineIndex].length);

    final beforeCursor = lines[lineIndex].substring(0, offset);

    final prefix =
        RegExp(r'[A-Za-z0-9_:]*$').firstMatch(beforeCursor)?.group(0) ?? '';

    final matches = _prompts
        .where(
          (prompt) =>
              prompt.word.toLowerCase().startsWith(prefix.toLowerCase()),
        )
        .take(100)
        .toList();

    if (matches.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No schema properties match: $prefix')),
      );
      return;
    }

    final chosen = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Bedrock Schema Completions'),
          content: SizedBox(
            width: 440,
            height: 380,
            child: ListView.builder(
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final prompt = matches[index];

                return ListTile(
                  dense: true,
                  title: Text(prompt.word),
                  subtitle: Text(
                    prompt is CodeFieldPrompt ? prompt.type : 'Property',
                  ),
                  onTap: () {
                    Navigator.of(dialogContext).pop(prompt.word);
                  },
                );
              },
            ),
          ),
        );
      },
    );

    if (!mounted || chosen == null || !identical(widget.controller, controller))
      return;

    controller.replaceSelection(
      chosen,
      CodeLineSelection(
        baseIndex: lineIndex,
        extentIndex: lineIndex,
        baseOffset: offset - prefix.length,
        extentOffset: offset,
      ),
    );
    _editorFocusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Text(
            _schemaStatus,
            style: const TextStyle(fontSize: 12),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        const Divider(height: 1),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: _prompts.isEmpty ? null : _showManualCompletions,
            icon: const Icon(Icons.code),
            label: const Text('Suggestions (Ctrl+Space)'),
          ),
        ),

        Expanded(
          child: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.space, control: true):
                  _showManualCompletions,
            },
            child: CodeAutocomplete(
              promptsBuilder: DefaultCodeAutocompletePromptsBuilder(
                directPrompts: _prompts,
              ),
              viewBuilder: (context, notifier, onSelected) {
                return PreferredSize(
                  preferredSize: const Size(320, 220),
                  child: Material(
                    elevation: 6,
                    borderRadius: BorderRadius.circular(8),
                    clipBehavior: Clip.antiAlias,
                    child: ValueListenableBuilder(
                      valueListenable: notifier,
                      builder: (context, value, _) {
                        final prompts = value.prompts.take(8).toList();

                        return SizedBox(
                          width: 320,
                          height: 220,
                          child: ListView.builder(
                            itemCount: prompts.length,
                            itemBuilder: (context, index) {
                              final prompt = prompts[index];

                              return ListTile(
                                dense: true,
                                selected: index == value.index,
                                title: Text(prompt.word),
                                subtitle: Text(
                                  prompt is CodeFieldPrompt
                                      ? prompt.type
                                      : 'Suggestion',
                                ),
                                onTap: () => onSelected(prompt.autocomplete),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
              child: CodeEditor(
                controller: widget.controller,
                focusNode: _editorFocusNode,
                wordWrap: false,
                style: const CodeEditorStyle(
                  backgroundColor: Color(0xFFF8F8F4),
                  textColor: Color(0xFF28323A),
                  cursorColor: Color(0xFF366B52),
                  selectionColor: Color(0x663B8867),
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
