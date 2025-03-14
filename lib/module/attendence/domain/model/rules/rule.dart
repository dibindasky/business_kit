import 'package:json_annotation/json_annotation.dart';

part 'rule.g.dart';

@JsonSerializable()
class Rule {
  @JsonKey(name: '_id')
  String? id;
  String? category;
  List<String>? rules;

  Rule({this.id, this.category, this.rules});

  factory Rule.fromJson(Map<String, dynamic> json) => _$RuleFromJson(json);

  Map<String, dynamic> toJson() => _$RuleToJson(this);

  Rule copyWith({
    String? id,
    String? category,
    List<String>? rules,
  }) {
    return Rule(
      id: id ?? this.id,
      category: category ?? this.category,
      rules: rules ?? this.rules,
    );
  }
}
