
import 'dart:convert';

import 'package:flutter/services.dart';

class BedrockSchemaLoader {
  BedrockSchemaLoader._();

  static final instance = BedrockSchemaLoader._();

  static const basePath =
      'assets/bedrock_schemas/1_21_80';

  final Map<String, Map<String, dynamic>> _cache = {};

  Future<Map<String, dynamic>> load(
    String relativePath,
  ) async {
    final cached = _cache[relativePath];
    if (cached != null) return cached;

    final normalized = relativePath.replaceAll('\\', '/');
    final parts = normalized.split('/');

    if (normalized.startsWith('/') ||
        parts.contains('..') ||
        parts.contains('')) {
      throw FormatException(
        'Invalid schema path: $relativePath',
      );
    }

    final assetKey = '$basePath/$normalized';

    final manifest =
        await AssetManifest.loadFromAssetBundle(rootBundle);

    final assets = manifest.listAssets();

    if (!assets.contains(assetKey)) {
      final related = assets
          .where(
            (path) =>
                path.startsWith(
                  'assets/bedrock_schemas/',
                ) &&
                path.endsWith('.json'),
          )
          .take(15)
          .join('\n');

      throw StateError(
        'Schema not bundled: $assetKey\n\n'
        'Schema files found in Flutter assets:\n'
        '${related.isEmpty ? "(none)" : related}',
      );
    }

    final contents = await rootBundle.loadString(assetKey);
    final decoded = jsonDecode(contents);

    if (decoded is! Map<String, dynamic>) {
      throw FormatException(
        'Expected JSON object: $assetKey',
      );
    }

    _cache[relativePath] = decoded;
    return decoded;
  }

  void clearCache() => _cache.clear();
}
