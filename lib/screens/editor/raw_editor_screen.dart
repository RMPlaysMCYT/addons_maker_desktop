import 'dart:convert';
import 'package:addons_maker_desktop/services/bedrock_schema/bedrock_schema_snippets_service.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_completion_service.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_loader.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_registry.dart';
import 'package:material_ui/material_ui.dart';
import 'package:re_editor/re_editor.dart';
import 'package:flutter/services.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_snippet_prompt.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_autocomplete_builder.dart';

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
  Map<String, dynamic>? _activeSchema;
  final _snippets = const BedrockSchemaSnippetService();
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

    if (oldWidget.filePath != widget.filePath ||
        !identical(oldWidget.controller, widget.controller)) {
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
        _activeSchema = null;
        _schemaStatus = 'No Bedrock schema mapped';
      });
      return;
    }

    setState(() {
      _prompts = [];
      _activeSchema = null;
      _schemaStatus = 'Loading $schemaPath...';
    });

    try {
      final schema = await BedrockSchemaLoader.instance.load(schemaPath);

      final rawPrompts = const BedrockSchemaCompletionService().getPrompts(schema);
      final prompts = rawPrompts.map<CodePrompt>((prompt) {
        return BedrockJsonSnippetPrompt(
          word: prompt.word,
          type: prompt is CodeFieldPrompt ? prompt.type : 'Property',
          schema: schema,
          controller: widget.controller,
        );
      }).toList();

      if (!mounted || widget.filePath != requestedFile) {
        return;
      }

      setState(() {
        _prompts = prompts;
        _activeSchema = schema;
        _schemaStatus = 'Bedrock 1.21.80 · ${prompts.length} suggestions';
      });
    } catch (error) {
      if (!mounted || widget.filePath != requestedFile) {
        return;
      }

      setState(() {
        _prompts = [];
        _activeSchema = null;
        _schemaStatus = 'Schema load failed: $error';
      });
    }
  }

  Future<void> _showManualCompletions() async {
    final schema = _activeSchema;
    if (schema == null || _prompts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No Bedrock schema loaded for this file.')),
      );
      return;
    }

    final editor = widget.controller;
    final selection = editor.selection;
    if (!selection.isCollapsed) return;

    final lines = editor.text.replaceAll('\r\n', '\n').split('\n');
    final lineIndex = selection.extentIndex;
    if (lineIndex < 0 || lineIndex >= lines.length) return;

    final line = lines[lineIndex];
    final offset = selection.extentOffset.clamp(0, line.length);
    final beforeCursor = line.substring(0, offset);

    // Handles: minecraft:dura| and "minecraft:dura|
    final unquotedPrefix = RegExp(r'[A-Za-z0-9_:]*$')
            .firstMatch(beforeCursor)?.group(0) ?? '';
    // Also handles: "minecraft:durability"|
    final quotedMatch = RegExp(r'"([^"\r\n]+)"$').firstMatch(beforeCursor);
    final prefix = unquotedPrefix.isNotEmpty
        ? unquotedPrefix
        : (quotedMatch?.group(1) ?? '');

    final search = TextEditingController(text: prefix);
    try {
      final chosen = await showDialog<String>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
          builder: (dialogContext, redraw) {
            final query = search.text.trim().toLowerCase();
            final found = _prompts.where((prompt) =>
              prompt.word.toLowerCase().contains(query)).toList();
            return AlertDialog(
              title: const Text('Bedrock Snippet Completions'),
              content: SizedBox(
                width: 460,
                height: 430,
                child: Column(children: [
                  TextField(
                    controller: search,
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search component or property...',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (_) => redraw(() {}),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('${found.length} matching properties'),
                  ),
                  const SizedBox(height: 8),
                  Expanded(child: ListView.builder(
                    itemCount: found.length,
                    itemBuilder: (context, index) {
                      final prompt = found[index];
                      return ListTile(
                        dense: true,
                        title: Text(prompt.word),
                        subtitle: Text(prompt is CodeFieldPrompt
                            ? prompt.type : 'Property'),
                        onTap: () => Navigator.of(dialogContext).pop(prompt.word),
                      );
                    },
                  )),
                ]),
              ),
            );
          },
        ),
      );

      if (!mounted || chosen == null ||
          !identical(widget.controller, editor)) return;

      // Quote-aware replacement. Resolve boundaries at the SAVED caret,
      // since the search box takes focus while the dialog is open.
      var start = offset - unquotedPrefix.length;
      var end = offset;
      if (unquotedPrefix.isEmpty && quotedMatch != null) {
        start = quotedMatch.start;
        end = offset;
      } else if (start > 0 && line[start - 1] == '"') {
        start -= 1; // Consume existing opening quote.
        if (end < line.length && line[end] == '"') {
          end += 1; // Consume existing closing quote.
        }
      }

      // If there is already a JSON value, only replace the key's spelling.
      // Never overwrite a component the user has already configured.
      final alreadyHasValue = line.substring(end).trimLeft().startsWith(':');
      final indent = RegExp(r'^[ \t]*').stringMatch(line) ?? '';
      final replacement = alreadyHasValue
          ? jsonEncode(chosen)
          : _snippets.buildPropertySnippet(
              schema: schema,
              propertyName: chosen,
              currentIndent: indent,
            );

      editor.replaceSelection(
        replacement,
        CodeLineSelection(
          baseIndex: lineIndex,
          extentIndex: lineIndex,
          baseOffset: start,
          extentOffset: end,
        ),
      );
      _editorFocusNode.requestFocus();
    } finally {
      // The dialog is closed when we reach here.
      search.dispose();
    }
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
              const SingleActivator(
                LogicalKeyboardKey.space,
                control: true,
              ): _showManualCompletions,
            },
            child: CodeAutocomplete(
            promptsBuilder: BedrockJsonAutocompleteBuilder(_prompts),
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
