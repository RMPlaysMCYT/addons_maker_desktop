import 'package:flutter_test/flutter_test.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/bedrock_schema_snippets_service.dart';

void main() {
  test('durability snippet resolves local schema ref and example', () {
    final schema = <String, dynamic>{
      'properties': {
        'minecraft:durability': {r'$ref': '#/definitions/BJ'},
      },
      'definitions': {
        'BJ': {
          'type': 'object',
          'examples': [
            {
              'damage_chance': {'min': 10, 'max': 50},
              'max_durability': 36,
            },
          ],
        },
      },
    };

    final result = const BedrockSchemaSnippetService().buildPropertySnippet(
      schema: schema,
      propertyName: 'minecraft:durability',
    );

    expect(result, '''"minecraft:durability": {
  "damage_chance": {
    "min": 10,
    "max": 50
  },
  "max_durability": 36
}''');
  });
}
