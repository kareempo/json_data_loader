import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;
import 'json_source.dart';

class JsonDataLoader {
  static Future<T> loadObject<T>({
    required JsonSource source,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    final jsonStr = await _loadJsonString(source);
    final decoded = json.decode(jsonStr);
    if (decoded is! Map<String, dynamic>) {
      throw Exception('JSON is not a Map<String, dynamic>');
    }
    return compute<Map<String, dynamic>, T>(fromJson, decoded);
  }

  static Future<List<T>> loadList<T>({
    required JsonSource source,
    required T Function(Map<String, dynamic>) fromJson,
  }) async {
    final jsonStr = await _loadJsonString(source);
    final decoded = json.decode(jsonStr);
    if (decoded is! List) {
      throw Exception('JSON is not a List<dynamic>');
    }
    return compute((List<dynamic> list) => list.map((e) => fromJson(e as Map<String, dynamic>)).toList(), decoded);
  }

  static Future<String> _loadJsonString(JsonSource source) async {
    if (source.isAsset) {
      return await rootBundle.loadString(source.pathOrUrl);
    } else if (source.isNetwork) {
      final response = await http.get(Uri.parse(source.pathOrUrl));
      if (response.statusCode == 200) {
        return response.body;
      } else {
        throw Exception('Failed to load from network: ${response.statusCode}');
      }
    } else {
      throw Exception('Unsupported JsonSource');
    }
  }
}
