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
    final match = RegExp(r'[A-Za-z0-9_:]*$').firstMatch(before);
    final input = match?.group(0) ?? '';
    if (input.isEmpty) return null;

    final query = input.toLowerCase();
    final matches = prompts
        .where((p) => p.word.toLowerCase().startsWith(query))
        .take(100)
        .toList();

    if (matches.isEmpty) return null;

    return CodeAutocompleteEditingValue(
      input: input,
      prompts: matches,
      index: 0,
    );
  }
}
