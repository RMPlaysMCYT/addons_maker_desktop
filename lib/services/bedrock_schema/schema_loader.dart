import 'dart:convert';

import 'package:flutter/services.dart';

class BedrockSchemaLoader{
  BedrockSchemaLoader._();

  static final instance = BedrockSchemaLoader._();
  static const basePath = 'assets/bedrock_schema/1.21.80';
  final Map<String, Map<String, dynamic>> _cache = {};

  Future<Map<String, dynamic>> load(String relativePath) async {
    final cached = _cache[relativePath];
    if(cached != null) return cached;
    
    if(relativePath.startsWith('/') || relativePath.startsWith('..') || relativePath.startsWith('\\')){
      throw FormatException('Invalid relative path: $relativePath');
    };

    final jsonText = await rootBundle.loadString('$basePath/$relativePath');
    final decoded = jsonDecode(jsonText);

    if(decoded is! Map<String, dynamic>){
      throw FormatException('Invalid JSON format: $relativePath');
    }

    _cache[relativePath] = decoded;
    return decoded;

  }
  void clearCache() {
    _cache.clear();
  }

}