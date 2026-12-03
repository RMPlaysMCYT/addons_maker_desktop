import 'package:re_editor/re_editor.dart';

import 'bedrock_schema_snippets_service.dart';
import 'schema_edit_service.dart';

class BedrockJsonSnippetPrompt extends CodeFieldPrompt {
  BedrockJsonSnippetPrompt({
    required super.word,
    required super.type,
    required this.schema,
    required this.controller,
  });

  final Map<String, dynamic> schema;
  final CodeLineEditingController controller;

  static const _snippetService =
      BedrockSchemaSnippetService();

  static const _editService =
      BedrockJsonEditService();

  // Default word completion.
  // Avoid passing multiline snippets into Re-Editor's
  // default autocomplete replacement mechanism.
  @override
  CodeAutocompleteResult get autocomplete {
    return CodeAutocompleteResult.fromWord(word);
  }

  // Custom multiline JSON snippet insertion.
  void insertSnippet() {
    final selection = controller.selection;

    if (!selection.isCollapsed) return;

    final lines = controller.text
        .replaceAll('\r\n', '\n')
        .split('\n');

    final index = selection.extentIndex;

    if (index < 0 || index >= lines.length) {
      return;
    }

    final line = lines[index];

    final offset = selection.extentOffset
        .clamp(0, line.length);

    final indent =
        RegExp(r'^[ \t]*').stringMatch(line) ?? '';

    // Generate the complete JSON property.
    final snippet = _snippetService.buildPropertySnippet(
      schema: schema,
      propertyName: word,
      currentIndent: indent,
    );

    // Calculate the exact replacement range.
    final edit = _editService.plan(
      line: line,
      caretOffset: offset,
      propertyName: word,
      snippet: snippet,
      nextSibling: _editService.nextLineLooksLikeSibling(
        lines,
        index,
      ),
    );

    if (edit == null) return;

    // Validate offsets before modifying the editor.
    if (edit.start < 0 ||
        edit.end > line.length ||
        edit.start > edit.end) {
      return;
    }

    // Insert using line-aware coordinates.
    controller.replaceSelection(
      edit.replacement,
      CodeLineSelection(
        baseIndex: index,
        extentIndex: index,
        baseOffset: edit.start,
        extentOffset: edit.end,
      ),
    );
  }
}