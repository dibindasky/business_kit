import 'package:json_annotation/json_annotation.dart';

import 'rule.dart';

part 'rules.g.dart';

@JsonSerializable()
class Rules {
  List<Rule>? rules;

  Rules({this.rules});

  factory Rules.fromJson(Map<String, dynamic> json) => _$RulesFromJson(json);

  Map<String, dynamic> toJson() => _$RulesToJson(this);

  Rules copyWith({
    List<Rule>? rules,
  }) {
    return Rules(
      rules: rules ?? this.rules,
    );
  }
}
