import 'package:addons_maker_desktop/services/app_settings.dart';

import 'dart:async';
import 'dart:convert';

import 'package:addons_maker_desktop/services/bedrock_schema/bedrock_schema_snippets_service.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_completion_service.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_loader.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_registry.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_snippet.prompt.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_edit_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:re_editor/re_editor.dart';
import 'package:flutter/services.dart';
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
  final _editService = const BedrockJsonEditService();
  String _schemaStatus = 'Detecting schema...';
  final FocusNode _editorFocusNode = FocusNode(debugLabel: 'BedrockRawEditor');
  late _DiagnosticEditorController _diagnosticController;
  Timer? _validationTimer;
  String? _lastObservedText;
  _JsonSyntaxIssue? _syntaxIssue;
  bool _validationPending = false;
  int _schemaRequest = 0;

  bool get _isJson => widget.filePath.toLowerCase().endsWith('.json');

  @override
  void initState() {
    super.initState();
    _attachDiagnostics();
    _loadSchema();
  }

  @override
  void didUpdateWidget(covariant RawEditorScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.filePath != widget.filePath ||
        !identical(oldWidget.controller, widget.controller)) {
      _validationTimer?.cancel();
      oldWidget.controller.removeListener(_onEditorChanged);
      _attachDiagnostics();
      _loadSchema();
    }
  }

  @override
  void dispose() {
    _validationTimer?.cancel();
    widget.controller.removeListener(_onEditorChanged);
    // The workspace owns widget.controller. Do not dispose it here,
    // including through CodeLineEditingControllerDelegate.dispose().
    _editorFocusNode.dispose();
    super.dispose();
  }

  void _attachDiagnostics() {
    _diagnosticController = _DiagnosticEditorController(
      delegate: widget.controller,
    );
    _lastObservedText = _isJson ? widget.controller.text : null;
    _syntaxIssue = _isJson ? _JsonSyntaxIssue.check(_lastObservedText!) : null;
    _diagnosticController.issue = _syntaxIssue;
    _validationPending = false;
    widget.controller.addListener(_onEditorChanged);
  }

  void _onEditorChanged() {
    if (!_isJson) return;
    final text = widget.controller.text;
    if (text == _lastObservedText) return; // Ignore caret-only changes.
    _lastObservedText = text;
    _validationTimer?.cancel();

    // Hide outdated diagnostics while the user is editing.
    if (!_validationPending || _syntaxIssue != null) {
      setState(() {
        _validationPending = true;
        _syntaxIssue = null;
        _diagnosticController.issue = null;
      });
    }

    final controller = _diagnosticController;
    _validationTimer = Timer(const Duration(milliseconds: 300), () {
      if (!mounted || !identical(controller, _diagnosticController)) return;
      final issue = _JsonSyntaxIssue.check(text);
      setState(() {
        _syntaxIssue = issue;
        controller.issue = issue;
        _validationPending = false;
      });
      controller.forceRepaint();
    });
  }

  Widget _buildSyntaxStatus(BuildContext context, bool dark) {
    final issue = _syntaxIssue;
    final color = issue != null
        ? (dark ? const Color(0xFFFF7777) : const Color(0xFFB91C1C))
        : _validationPending
        ? Theme.of(context).colorScheme.onSurfaceVariant
        : (dark ? const Color(0xFF81C784) : const Color(0xFF237A3B));
    final message = _validationPending
        ? 'Checking JSON syntax...'
        : issue == null
        ? 'JSON syntax valid · 0 errors'
        : '1 syntax error · Line ${issue.line + 1}, '
              'Column ${issue.column + 1}: ${issue.message}';
    return Tooltip(
      message: message,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Row(
          children: [
            Icon(
              issue != null
                  ? Icons.error_outline
                  : _validationPending
                  ? Icons.schedule
                  : Icons.check_circle_outline,
              color: color,
              size: 16,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: color, fontSize: 12),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadSchema() async {
    final request = ++_schemaRequest;
    final requestedFile = widget.filePath;
    final requestedController = widget.controller;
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

      final rawPrompts = const BedrockSchemaCompletionService().getPrompts(
        schema,
      );
      final prompts = rawPrompts.map<CodePrompt>((prompt) {
        return BedrockJsonSnippetPrompt(
          word: prompt.word,
          type: prompt is CodeFieldPrompt ? prompt.type : 'Property',
          schema: schema,
          controller: requestedController,
        );
      }).toList();

      if (!mounted ||
          request != _schemaRequest ||
          widget.filePath != requestedFile ||
          !identical(widget.controller, requestedController)) {
        return;
      }

      setState(() {
        _prompts = prompts;
        _activeSchema = schema;
        _schemaStatus = 'Bedrock 1.21.80 · ${prompts.length} suggestions';
      });
    } catch (error) {
      if (!mounted ||
          request != _schemaRequest ||
          widget.filePath != requestedFile ||
          !identical(widget.controller, requestedController)) {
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
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No Bedrock schema loaded for this file.'),
        ),
      );
      return;
    }

    final editor = widget.controller;
    final requestedFile = widget.filePath;
    final originalText = editor.text;
    final selection = editor.selection;
    if (!selection.isCollapsed) return;

    final lines = originalText.replaceAll('\r\n', '\n').split('\n');
    final lineIndex = selection.extentIndex;
    if (lineIndex < 0 || lineIndex >= lines.length) return;

    final line = lines[lineIndex];
    final offset = selection.extentOffset.clamp(0, line.length);
    final beforeCursor = line.substring(0, offset);
    final token =
        RegExp(r'[A-Za-z0-9_:]*$').firstMatch(beforeCursor)?.group(0) ?? '';
    final completedKey = RegExp(r'"([^"\r\n]+)"$')
        .firstMatch(beforeCursor)
        ?.group(1);
    final query = token.isNotEmpty ? token : (completedKey ?? '');

    // The dialog owns its TextEditingController and disposes it when the
    // dismissed route is actually removed, not when showDialog completes.
    final chosen = await showDialog<String>(
      context: context,
      builder: (_) =>
          _BedrockCompletionDialog(prompts: _prompts, initialQuery: query),
    );

    if (!mounted ||
        chosen == null ||
        widget.filePath != requestedFile ||
        !identical(widget.controller, editor) ||
        editor.text != originalText) {
      return;
    }

    final indent = RegExp(r'^[ \t]*').stringMatch(line) ?? '';
    final snippet = _snippets.buildPropertySnippet(
      schema: schema,
      propertyName: chosen,
      currentIndent: indent,
    );
    final plan = _editService.plan(
      line: line,
      caretOffset: offset,
      propertyName: chosen,
      snippet: snippet,
      nextSibling: _editService.nextLineLooksLikeSibling(lines, lineIndex),
    );

    if (plan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Place the cursor on a standalone JSON property key or empty line.',
          ),
        ),
      );
      return;
    }

    editor.replaceSelection(
      plan.replacement,
      CodeLineSelection(
        baseIndex: lineIndex,
        extentIndex: lineIndex,
        baseOffset: plan.start,
        extentOffset: plan.end,
      ),
    );

    // Do not force focus while the dialog route is popping.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _editorFocusNode.canRequestFocus) {
        _editorFocusNode.requestFocus();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = AppSettings.instance;
    return ListenableBuilder(
      listenable: settings,
      builder: (context, _) {
        final dark = settings.editorIsDark(context);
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
                                    onTap: () {
                                      if (prompt is BedrockJsonSnippetPrompt) {
                                        prompt.insertSnippet();
                                      } else {
                                        onSelected(
                                          value
                                              .copyWith(index: index)
                                              .autocomplete,
                                        );
                                      }
                                    },
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  child: MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(textScaler: TextScaler.noScaling),
                    child: CodeEditor(
                      key: ObjectKey(_diagnosticController),
                      controller: _diagnosticController,
                      focusNode: _editorFocusNode,
                      wordWrap: settings.wordWrap,
                      style: CodeEditorStyle(
                        fontFamily: settings.editorFont,
                        backgroundColor: dark
                            ? const Color(0xFF252526)
                            : const Color(0xFFF8F8F4),
                        textColor: dark
                            ? const Color(0xFFD4D4D4)
                            : const Color(0xFF28323A),
                        cursorColor: dark
                            ? const Color(0xFFFFFFFF)
                            : const Color(0xFF366B52),
                        selectionColor: dark
                            ? const Color(0x665B9BD5)
                            : const Color(0x663B8867),
                        fontSize: settings.editorSize,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (_isJson) ...[
              const Divider(height: 1),
              _buildSyntaxStatus(context, dark),
            ],
          ],
        );
      },
    );
  }
}

/// The parser reports the first strict JSON syntax error, using UTF-16 offsets.
/// Positions are zero-based internally; the UI displays one-based positions.
class _JsonSyntaxIssue {
  const _JsonSyntaxIssue({
    required this.line,
    required this.column,
    required this.markLine,
    required this.markColumn,
    required this.message,
  });

  final int line;
  final int column;
  final int markLine;
  final int markColumn;
  final String message;

  static _JsonSyntaxIssue? check(String text) {
    // Normalize line breaks before parsing and locating the error.
    final source = text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    try {
      jsonDecode(source);
      return null;
    } on FormatException catch (error) {
      final offset = (error.offset ?? source.length)
          .clamp(0, source.length)
          .toInt();
      final before = source.substring(0, offset);
      final line = '\n'.allMatches(before).length;
      final column = offset - before.lastIndexOf('\n') - 1;
      final lines = source.split('\n');

      // There is no glyph to underline at EOF or on an empty line.
      // Mark the nearest preceding nonempty line instead, but retain the
      // actual parser position in the status bar.
      var markLine = line;
      while (markLine > 0 && lines[markLine].trim().isEmpty) {
        markLine--;
      }
      final markText = lines[markLine];
      final markColumn = markText.isEmpty
          ? 0
          : (markLine == line ? column : markText.length - 1)
                .clamp(0, markText.length - 1)
                .toInt();
      return _JsonSyntaxIssue(
        line: line,
        column: column,
        markLine: markLine,
        markColumn: markColumn,
        message: error.message,
      );
    }
  }
}

/// Decorates the existing workspace controller rather than cloning its text.
/// This keeps the original controller, undo history, and snippet edits intact.
class _DiagnosticEditorController extends CodeLineEditingControllerDelegate {
  _DiagnosticEditorController({required super.delegate});

  _JsonSyntaxIssue? issue;

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    required int index,
    required TextSpan textSpan,
    required TextStyle style,
  }) {
    final original = super.buildTextSpan(
      context: context,
      index: index,
      textSpan: textSpan,
      style: style,
    );
    final diagnostic = issue;
    if (diagnostic == null ||
        codeLines.index2lineIndex(index) != diagnostic.markLine) {
      return original;
    }

    const errorStyle = TextStyle(
      decoration: TextDecoration.underline,
      decorationStyle: TextDecorationStyle.wavy,
      decorationColor: Color(0xFFF04444),
      decorationThickness: 1.5,
    );

    // The current editor renders plain text. If a syntax theme supplies a
    // nested span tree later, preserve it and underline the affected line.
    final text = original.text;
    if (text == null ||
        text.isEmpty ||
        (original.children?.isNotEmpty ?? false)) {
      return TextSpan(style: errorStyle, children: [original]);
    }
    var start = diagnostic.markColumn.clamp(0, text.length - 1).toInt();
    // Do not split a UTF-16 surrogate pair when highlighting a character.
    final unit = text.codeUnitAt(start);
    if (unit >= 0xDC00 && unit <= 0xDFFF && start > 0) start--;
    final first = text.codeUnitAt(start);
    var end =
        start +
        ((first >= 0xD800 && first <= 0xDBFF && start + 1 < text.length)
            ? 2
            : 1);
    // If the parser stopped at a quoted key, underline the whole key.
    if (text[start] == '"') {
      final match = RegExp(r'"(?:[^"\\]|\\.)*"').matchAsPrefix(text, start);
      if (match != null) end = match.end;
    }
    return TextSpan(
      style: original.style ?? style,
      children: [
        if (start > 0) TextSpan(text: text.substring(0, start)),
        TextSpan(text: text.substring(start, end), style: errorStyle),
        if (end < text.length) TextSpan(text: text.substring(end)),
      ],
    );
  }
}

/// Owns its search controller for the entire lifetime of the dialog route.
class _BedrockCompletionDialog extends StatefulWidget {
  const _BedrockCompletionDialog({
    required this.prompts,
    required this.initialQuery,
  });

  final List<CodePrompt> prompts;
  final String initialQuery;

  @override
  State<_BedrockCompletionDialog> createState() =>
      _BedrockCompletionDialogState();
}

class _BedrockCompletionDialogState extends State<_BedrockCompletionDialog> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim().toLowerCase();
    final matches = widget.prompts
        .where((prompt) => prompt.word.toLowerCase().contains(query))
        .toList();
    return AlertDialog(
      title: const Text('Bedrock Snippet Completions'),
      content: SizedBox(
        width: 460,
        height: 430,
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Search component or property...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('${matches.length} matching properties'),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: matches.length > 150 ? 150 : matches.length,
                itemBuilder: (context, index) {
                  final prompt = matches[index];
                  return ListTile(
                    dense: true,
                    title: Text(prompt.word),
                    subtitle: Text(
                      prompt is CodeFieldPrompt ? prompt.type : 'Property',
                    ),
                    onTap: () => Navigator.of(context).pop(prompt.word),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
