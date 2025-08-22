import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart' as yaml;
import 'package:yaml/yaml.dart';
import 'package:toml/toml.dart';

/// Represents a request.
class Request {
  Request({
    required this.id,
    required this.name,
    required this.items,
  });

  final int id;
  final String name;
  final List<RequestItem> items;

  factory Request.fromJson(Map<String, dynamic> json) {
    return Request(
      id: json['id'] as int,
      name: json['name'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => RequestItem.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'items': items.map((e) => e.toJson()).toList(),
      };
}

class RequestItem {
  RequestItem({
    required this.itemId,
    required this.quantity,
  });

  final int itemId;
  final int quantity;

  factory RequestItem.fromJson(Map<String, dynamic> json) {
    return RequestItem(
      itemId: json['itemId'] as int,
      quantity: json['quantity'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'itemId': itemId,
        'quantity': quantity,
      };
}

Future<void> main() async {
  final file = File('request.json');
  if (!await file.exists()) {
    print('File request.json not found');
    return;
  }

  final jsonString = await file.readAsString();
  final Map<String, dynamic> jsonMap = jsonDecode(jsonString);

  final request = Request.fromJson(jsonMap);

  // Serialize to YAML
  final yamlString = jsonToYaml(request.toJson());
  print('--- YAML ---');
  print(yamlString);

  // Serialize to TOML
  final tomlString = jsonToToml(request.toJson());
  print('--- TOML ---');
  print(tomlString);
}

/// Converts JSON-like Map to YAML string
String jsonToYaml(Map<String, dynamic> json) {
  // Using JsonEncoder to ensure proper conversion for yaml
  return json2yaml(json);
}

/// Converts JSON-like Map to TOML string
String jsonToToml(Map<String, dynamic> json) {
  final doc = TomlDocument.fromMap(json);
  return doc.toString();
}
