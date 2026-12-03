import 'dart:convert';

import 'package:flutter/services.dart';

class BedrockSchemaLoader {
  BedrockSchemaLoader._();

  static final instance = BedrockSchemaLoader._();
  static const basePath = 'assets/bedrock_schemas/1_21_80';
  final Map<String, Map<String, dynamic>> _cache = {};

  Future<Map<String, dynamic>> load(String relativePath) async {
    final cached = _cache[relativePath];
    if (cached != null) return cached;

    final parts = relativePath.replaceAll('\\', '/').split('/');

    if (parts.contains('..') ||
        relativePath.startsWith('/') ||
        relativePath.startsWith('\\')) {
      throw FormatException('Invalid schema path: $relativePath');
    }

    final assetKey = '$basePath/$relativePath';

    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);

    final bundledAssets = manifest.listAssets();

    if (!bundledAssets.contains(assetKey)) {
      final category = relativePath.split('/').take(2).join('/');

      final candidates = bundledAssets
          .where(
            (path) =>
                path.startsWith('$basePath/$category/') &&
                path.endsWith('.json'),
          )
          .take(10)
          .join('\n');

      throw StateError(
        'Schema is not bundled: $assetKey\n'
        'Available schemas in this category:\n'
        '${candidates.isEmpty ? "(none)" : candidates}',
      );
    }

    final jsonText = await rootBundle.loadString(assetKey);
    final decoded = jsonDecode(jsonText);

    if (decoded is! Map<String, dynamic>) {
      throw FormatException('Schema is not a JSON object: $assetKey');
    }

    _cache[relativePath] = decoded;
    return decoded;
  }

  void clearCache() {
    _cache.clear();
  }
}
