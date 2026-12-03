import 'package:addons_maker_desktop/services/bedrock_schema/bedrock_schema_snippets_service.dart';
import 'package:flutter/services.dart';
import 'package:re_editor/re_editor.dart';


class BedrockJsonSnippetPrompt extends CodeFieldPrompt {
  BedrockJsonSnippetPrompt({
    required super.word,
    required super.type,
    required this.schema,
    required this.controller,
  });

  final Map<String, dynamic> schema;
  final CodeLineEditingController controller;
  static const snippetService = BedrockSchemaSnippetService();

  @override
  CodeAutocompleteResult get autocomplete {
    final selection = controller.selection;
    if (!selection.isCollapsed) {
      return CodeAutocompleteResult.fromWord(word);
    }

    final lines = controller.text.replaceAll('\r\n', '\n').split('\n');
    final lineIndex = selection.extentIndex;
    if (lineIndex < 0 || lineIndex >= lines.length) {
      return CodeAutocompleteResult.fromWord(word);
    }

    final line = lines[lineIndex];
    final offset = selection.extentOffset.clamp(0, line.length);
    final before = line.substring(0, offset);

    final insideQuotedText = RegExp(r'"[^"\r\n]*$').hasMatch(before);
    if (insideQuotedText) {
      return CodeAutocompleteResult.fromWord(word);
    }

    final indent = RegExp(r'^[ \t]*').stringMatch(line) ?? '';
    final snippet = snippetService.buildPropertySnippet(
      schema: schema,
      propertyName: word,
      currentIndent: indent,
    );
    return CodeAutocompleteResult(
      input: snippet,
      word: word,
      selection: TextSelection.collapsed(offset: snippet.length),
    );
  }
}
