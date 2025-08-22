import 'package:source_gen/source_gen.dart';
import 'package:build/build.dart';
import 'package:analyzer/dart/element/element.dart';
import 'serializable.dart';

class SerializationGenerator extends GeneratorForAnnotation<Serializable> {
  @override
  String generateForAnnotatedElement(
      Element element, ConstantReader annotation, BuildStep buildStep) {
    if (element is! ClassElement) {
      throw InvalidGenerationSourceError(
          'Serializable can only be applied to classes.');
    }

    final className = element.name;
    final buffer = StringBuffer();

    // Generate fromJson
    buffer.writeln('$className _\$${className}FromJson(Map<String, dynamic> json) => $className(');

    for (final field in element.fields.where((f) => !f.isStatic)) {
      final type = field.type.getDisplayString(withNullability: true);
      final name = field.name;

      if (type == 'DateTime') {
        buffer.writeln(
            '  $name: json[\'$name\'] == null ? null : DateTime.parse(json[\'$name\'] as String),');
      } else {
        buffer.writeln('  $name: json[\'$name\'] as $type,');
      }
    }

    buffer.writeln(');');

    // Generate toJson
    buffer.writeln('Map<String, dynamic> _\$${className}ToJson($className instance) => {');
    for (final field in element.fields.where((f) => !f.isStatic)) {
      final name = field.name;
      final type = field.type.getDisplayString(withNullability: true);

      if (type == 'DateTime') {
        buffer.writeln('  \'$name\': instance.$name?.toString(),');
      } else {
        buffer.writeln('  \'$name\': instance.$name,');
      }
    }
    buffer.writeln('};');

    return buffer.toString();
  }
}

Builder serializationBuilder(BuilderOptions options) =>
    SharedPartBuilder([SerializationGenerator()], 'serialization');