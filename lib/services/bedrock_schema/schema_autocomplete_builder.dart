import 'package:flutter/widgets.dart';
import 'package:re_editor/re_editor.dart';

class BedrockJsonAutocompleteBuilder implements CodeAutocompletePromptsBuilder {
  const BedrockJsonAutocompleteBuilder(this.prompts);

  final List<CodePrompt> prompts;

  @override
  CodeAutocompleteEditingValue? build(
    BuildContext context,
    CodeLine codeLine,
    CodeLineSelection selection,
  ) {
    if (!selection.isCollapsed) return null;

    final offset = selection.extentOffset.clamp(0, codeLine.text.length);
    final before = codeLine.text.substring(0, offset);
    final after = codeLine.text.substring(offset).trimLeft();
    final token = RegExp(r'^[ \t]*([A-Za-z0-9_:]+)$').firstMatch(before);
    if (token == null) return null;
    if (after.startsWith(':')) return null; // Existing property with a value.
    if (after.isNotEmpty &&
        !after.startsWith(',') &&
        !after.startsWith('}') &&
        !after.startsWith(']')) {
      return null;
    }

    final input = token.group(1)!;
    final matches = prompts
        .where((p) => p.word.toLowerCase().startsWith(input.toLowerCase()))
        .take(80)
        .toList();
    if (matches.isEmpty) return null;

    return CodeAutocompleteEditingValue(
      input: input,
      prompts: matches,
      index: 0,
    );
  }
}
