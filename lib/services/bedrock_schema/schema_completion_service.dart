import 'dart:collection';

import 'package:re_editor/re_editor.dart';

class BedrockSchemaCompletionService {
  const BedrockSchemaCompletionService();

  List<CodePrompt> getPrompts(
    Map<String, dynamic> schema, {
    int maxPrompts = 5000,
  }) {
    final results = <String, String>{};
    final queue = Queue<Map>();
    final visited = HashSet<Map>.identity();
    queue.add(schema);

    Map? resolveRef(String ref) {
      if (!ref.startsWith('#/')) return null;
      dynamic node = schema;
      for (final segment in ref.substring(2).split('/')) {
        if (node is! Map) return null;
        final key = segment.replaceAll('~1', '/').replaceAll('~0', '~');
        node = node[key];
      }
      return node is Map ? node : null;
    }

    void enqueue(dynamic node) {
      if (node is Map) {
        queue.add(node);
      }
    }

    while (queue.isNotEmpty &&
        results.length < maxPrompts &&
        visited.length < 5000) {
      final node = queue.removeFirst();

      if (!visited.add(node)) continue;

      final ref = node[r'$ref'];
      if (ref is String) {
        enqueue(resolveRef(ref));
      }

      final properties = node['properties'];

      if (properties is Map) {
        for (final entry in properties.entries) {
          final key = entry.key.toString();
          final definition = entry.value;

          String type = 'Property';

          if (definition is Map) {
            final declaredType = definition['type'];
            if (declaredType is String) {
              type = declaredType;
            } else if (declaredType is List) {
              type = declaredType.join(' / ');
            } else if (definition['title'] is String) {
              type = definition['title'] as String;
            }
          }

          results.putIfAbsent(key, () => type);
          enqueue(definition);

          if (results.length >= maxPrompts) break;
        }
      }
      for (final keyword in ['oneOf', 'anyOf', 'allOf']) {
        final alternatives = node[keyword];

        if (alternatives is List) {
          for (final alternative in alternatives) {
            enqueue(alternative);
          }
        }
      }

      final patternProperties = node['patternProperties'];
      if (patternProperties is Map) {
        for (final value in patternProperties.values) {
          enqueue(value);
        }
      }
      for (final keyword in [
        'items',
        'additionalProperties',
        'additionalItems',
        'contains',
        'if',
        'then',
        'else',
        'dependentSchemas',
        'prefixItems',
        'unevaluatedProperties',
      ]) {
        final value = node[keyword];

        if (value is Map) {
          if (keyword == 'dependentSchemas') {
            for (final definition in value.values) {
              enqueue(definition);
            }
          } else {
            enqueue(value);
          }
        } else if (value is List) {
          for (final definition in value) {
            enqueue(definition);
          }
        }
      }
    }

    final sorted = results.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return sorted
        .map<CodePrompt>(
          (entry) => CodeFieldPrompt(word: entry.key, type: entry.value),
        )
        .toList();
  }
}
