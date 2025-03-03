// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Rule _$RuleFromJson(Map<String, dynamic> json) => Rule(
      id: json['_id'] as String?,
      category: json['category'] as String?,
      rules:
          (json['rules'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RuleToJson(Rule instance) => <String, dynamic>{
      '_id': instance.id,
      'category': instance.category,
      'rules': instance.rules,
    };
