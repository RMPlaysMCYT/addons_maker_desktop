import 'package:flutter/services.dart';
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
  static const _snippetService = BedrockSchemaSnippetService();
  static const _editService = BedrockJsonEditService();

  @override
  CodeAutocompleteResult get autocomplete {
    final selection = controller.selection;
    if (!selection.isCollapsed) return CodeAutocompleteResult.fromWord(word);
    final lines = controller.text.replaceAll('\r\n', '\n').split('\n');
    final index = selection.extentIndex;
    if (index < 0 || index >= lines.length) {
      return CodeAutocompleteResult.fromWord(word);
    }

    final line = lines[index];
    final offset = selection.extentOffset.clamp(0, line.length);
    final before = line.substring(0, offset);
    final tokenMatch = RegExp(r'^[ \t]*([A-Za-z0-9_:]+)$').firstMatch(before);
    if (tokenMatch == null) return CodeAutocompleteResult.fromWord(word);

    final indent = RegExp(r'^[ \t]*').stringMatch(line) ?? '';
    final snippet = _snippetService.buildPropertySnippet(
      schema: schema,
      propertyName: word,
      currentIndent: indent,
    );
    final edit = _editService.plan(
      line: line,
      caretOffset: offset,
      propertyName: word,
      snippet: snippet,
      nextSibling: _editService.nextLineLooksLikeSibling(lines, index),
    );
    if (edit == null || edit.replacement != snippet &&
        !edit.replacement.startsWith(snippet)) {
      return CodeAutocompleteResult.fromWord(word);
    }
    return CodeAutocompleteResult(
      input: edit.replacement,
      word: word,
      selection: TextSelection.collapsed(offset: edit.replacement.length),
    );
  }
}
