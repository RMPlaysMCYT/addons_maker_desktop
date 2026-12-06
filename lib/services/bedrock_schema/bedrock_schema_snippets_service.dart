import 'dart:collection';
import 'dart:convert';

class BedrockSchemaSnippetService {
  const BedrockSchemaSnippetService();

  String buildPropertySnippet({
    required Map<String, dynamic> schema,
    required String propertyName,
    String currentIndent = '',
  }) {
    final definition = _findProperty(schema, propertyName);
    dynamic value = definition == null
        ? <String, dynamic>{}
        : _starterValue(schema, definition, 0);

    // Some historical Bedrock schemas reference other files that this simple
    // resolver cannot follow. Do not suggest a misleading `minecraft:x: null`.
    if (value == null && propertyName.startsWith('minecraft:')) {
      value = <String, dynamic>{};
    }

    // Optional curated starter for the durability example. Schema examples or
    // defaults still take priority when they resolve to a non-empty value.
    if (propertyName == 'minecraft:durability' &&
        (value == null || (value is Map && value.isEmpty))) {
      value = <String, dynamic>{
        'damage_chance': {'min': 10, 'max': 50},
        'max_durability': 36,
      };
    }

    final jsonValue = const JsonEncoder.withIndent('  ').convert(value);
    // JSON encoder starts nested lines at column 0. Align those lines
    // with the indentation of the property key in the edited document.
    final indentedValue = jsonValue.replaceAll('\n', '\n$currentIndent');
    return '${jsonEncode(propertyName)}: $indentedValue';
  }

  Map? _findProperty(Map root, String propertyName) {
    final pending = Queue<Map>()..add(root);
    final visited = HashSet<Map>.identity();

    void add(dynamic item) {
      if (item is Map) pending.add(item);
    }

    while (pending.isNotEmpty && visited.length < 25000) {
      final node = pending.removeFirst();
      if (!visited.add(node)) continue;

      final properties = node['properties'];
      if (properties is Map) {
        final match = properties[propertyName];
        if (match is Map) return match;
        for (final value in properties.values) {
          add(value);
        }
      }

      final ref = node[r'$ref'];
      if (ref is String) add(_followLocalRef(root, ref));

      for (final key in ['definitions', r'$defs', 'patternProperties']) {
        final definitions = node[key];
        if (definitions is Map) {
          for (final value in definitions.values) {
            add(value);
          }
        }
      }
      for (final key in ['allOf', 'oneOf', 'anyOf']) {
        final options = node[key];
        if (options is List) {
          for (final option in options) {
            add(option);
          }
        }
      }
      add(node['items']);
      add(node['additionalProperties']);
    }
    return null;
  }

  Map? _followLocalRef(Map root, String ref) {
    if (!ref.startsWith('#/')) return null;
    dynamic node = root;
    for (final rawSegment in ref.substring(2).split('/')) {
      if (node is! Map) return null;
      final segment = rawSegment.replaceAll('~1', '/').replaceAll('~0', '~');
      node = node[segment];
    }
    return node is Map ? node : null;
  }

  Map _resolveDefinition(Map root, Map definition) {
    Map current = definition;
    final visitedRefs = <String>{};
    for (var i = 0; i < 16; i++) {
      final ref = current[r'$ref'];
      if (ref is! String || !visitedRefs.add(ref)) break;
      final target = _followLocalRef(root, ref);
      if (target == null) break;
      final overlay = Map.of(current)..remove(r'$ref');
      current = {...target, ...overlay};
    }
    return current;
  }

  dynamic _starterValue(Map root, Map definition, int depth) {
    if (depth > 5) return null;
    final node = _resolveDefinition(root, definition);

    if (node.containsKey('const')) return node['const'];
    if (node.containsKey('default')) return node['default'];

    // Blockception's durability definition has exactly the requested example.
    final examples = node['examples'];
    if (examples is List && examples.isNotEmpty) {
      final candidate = examples.first;
      if (jsonEncode(candidate).length <= 6000) return candidate;
    }

    final possibleValues = node['enum'];
    if (possibleValues is List && possibleValues.isNotEmpty) {
      return possibleValues.first;
    }

    final type = node['type'];
    if (type == 'array') return <dynamic>[];
    if (type == 'boolean') return false;
    if (type == 'integer' || type == 'number') {
      final minimum = node['minimum'];
      return minimum is num && minimum > 0 ? minimum : 0;
    }
    if (type == 'string') return '';

    final properties = node['properties'];
    if (type == 'object' || properties is Map) {
      final object = <String, dynamic>{};
      if (properties is! Map) return object;

      final requiredFields = node['required'];
      final requiredKeys = requiredFields is List
          ? requiredFields.whereType<String>().toSet()
          : <String>{};

      // A small schema can be scaffolded fully. For larger schemas, avoid
      // inserting dozens of optional fields; use required fields only.
      final keys = properties.length <= 6
          ? properties.keys.toList()
          : properties.keys.where(requiredKeys.contains).toList();

      for (final key in keys.take(10)) {
        final child = properties[key];
        if (child is Map) {
          object[key.toString()] = _starterValue(root, child, depth + 1);
        }
      }
      return object;
    }

    for (final key in ['oneOf', 'anyOf', 'allOf']) {
      final variants = node[key];
      if (variants is List && variants.isNotEmpty && variants.first is Map) {
        return _starterValue(root, variants.first as Map, depth + 1);
      }
    }
    // This is valid JSON but the user may have to edit it to satisfy schema.
    return null;
  }
}
