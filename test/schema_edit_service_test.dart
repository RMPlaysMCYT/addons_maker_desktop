import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:addons_maker_desktop/services/bedrock_schema/schema_edit_service.dart';

void main() {
  const edits = BedrockJsonEditService();
  const snippet = '"minecraft:durability": {"max_durability": 36}';

  test('unquoted partial key becomes quoted property and snippet', () {
    const line = '    minecraft:dura';
    final plan = edits.plan(
      line: line,
      caretOffset: line.length,
      propertyName: 'minecraft:durability',
      snippet: snippet,
      nextSibling: true,
    )!;
    final result = line.replaceRange(plan.start, plan.end, plan.replacement);
    expect(result, '    $snippet,');
    expect(jsonDecode('{$result"foo": true}'), isA<Map>());
  });

  test('partially quoted key consumes both old quotes', () {
    const line = '    "minecraft:dura"';
    final plan = edits.plan(
      line: line,
      caretOffset: line.length - 1,
      propertyName: 'minecraft:durability',
      snippet: snippet,
    )!;
    expect(line.replaceRange(plan.start, plan.end, plan.replacement), '    $snippet');
  });

  test('completed key with existing value only changes key', () {
    const line = '    "minecraft:dura": {"max_durability": 14}';
    const caret = '    "minecraft:dura"'.length;
    final plan = edits.plan(
      line: line,
      caretOffset: caret,
      propertyName: 'minecraft:durability',
      snippet: snippet,
    )!;
    expect(
      line.replaceRange(plan.start, plan.end, plan.replacement),
      '    "minecraft:durability": {"max_durability": 14}',
    );
  });

  test('does not overwrite JSON string values', () {
    const line = '    "identifier": "myaddon:mob"';
    final plan = edits.plan(
      line: line,
      caretOffset: line.length - 1,
      propertyName: 'minecraft:health',
      snippet: snippet,
    );
    expect(plan, isNull);
  });

  test('recognizes following sibling key', () {
    expect(
      edits.nextLineLooksLikeSibling([
        '{',
        '  "minecraft:dura"',
        '  "minecraft:physics": {},',
        '}',
      ], 1),
      isTrue,
    );
  });
}
