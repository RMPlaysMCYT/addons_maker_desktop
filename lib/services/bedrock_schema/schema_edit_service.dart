import 'dart:convert';
class BedrockJsonEditPlan {
  const BedrockJsonEditPlan({
    required this.start,
    required this.end,
    required this.replacement,
  });

  final int start;
  final int end;
  final String replacement;
}

class BedrockJsonEditService {
  const BedrockJsonEditService();

  bool nextLineLooksLikeSibling(List<String> lines, int currentIndex) {
    for (var index = currentIndex + 1; index < lines.length; index++) {
      final trimmed = lines[index].trimLeft();
      if (trimmed.isEmpty) continue;
      if (trimmed.startsWith('}') || trimmed.startsWith(']')) {
        return false;
      }
      return trimmed.startsWith('"') ||
          RegExp(r'^[A-Za-z0-9_]+:[A-Za-z0-9_:]+').hasMatch(trimmed);
    }
    return false;
  }

  BedrockJsonEditPlan? plan({
    required String line,
    required int caretOffset,
    required String propertyName,
    required String snippet,
    bool nextSibling = false,
  }) {
    if (caretOffset < 0 || caretOffset > line.length) return null;

    final left = line.substring(0, caretOffset);
    var start = caretOffset;
    var end = caretOffset;
    final tokenMatch = RegExp(r'[A-Za-z0-9_:]*$').firstMatch(left);
    final token = tokenMatch?.group(0) ?? '';

    if (token.isNotEmpty) {
      start = caretOffset - token.length;
      // If the user already typed an opening double quote, consume it.
      if (start > 0 && line[start - 1] == '"') {
        start--;
        // Consume an existing closing quote too, to avoid ""key"".
        if (end < line.length && line[end] == '"') end++;
      }
    } else {
      // Support the caret after a complete quoted key: "key"|
      final completeKey = RegExp(r'"([^"\r\n]+)"$').firstMatch(left);
      if (completeKey != null) {
        start = completeKey.start;
      } else if (end < line.length && line[end] == '"') {
        // Support an empty quoted key: "|"
        if (start > 0 && line[start - 1] == '"') {
          start--;
          end++;
        }
      }
    }

    // Only replace standalone property keys (never JSON values or expressions).
    if (line.substring(0, start).trim().isNotEmpty) return null;

    final suffix = line.substring(end).trimLeft();
    final hasValue = suffix.startsWith(':');
    if (suffix.isNotEmpty &&
        !hasValue &&
        !suffix.startsWith(',') &&
        !suffix.startsWith('}') &&
        !suffix.startsWith(']')) {
      return null;
    }

    // If a value already exists, preserve it and only correct the quoted key.
    var replacement = hasValue ? jsonEncode(propertyName) : snippet;
    if (!hasValue && nextSibling && !suffix.startsWith(',')) {
      replacement += ',';
    }

    return BedrockJsonEditPlan(
      start: start,
      end: end,
      replacement: replacement,
    );
  }
}
