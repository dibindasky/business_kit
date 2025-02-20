import 'package:json_annotation/json_annotation.dart';

part 'conversation.g.dart';

@JsonSerializable()
class Conversation {
  @JsonKey(name: 'reported_from')
  String? reportedFrom;
  @JsonKey(name: 'report_or_solution')
  String? reportOrSolution;
  DateTime? time;
  String? name;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;
  String? designation;
  @JsonKey(name: 'responded_from')
  String? respondedFrom;

  Conversation({
    this.reportedFrom,
    this.reportOrSolution,
    this.time,
    this.name,
    this.profilePicture,
    this.designation,
    this.respondedFrom,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return _$ConversationFromJson(json);
  }

  Map<String, dynamic> toJson() => _$ConversationToJson(this);

  Conversation copyWith({
    String? reportedFrom,
    String? reportOrSolution,
    DateTime? time,
    String? name,
    String? profilePicture,
    String? designation,
    String? respondedFrom,
  }) {
    return Conversation(
      reportedFrom: reportedFrom ?? this.reportedFrom,
      reportOrSolution: reportOrSolution ?? this.reportOrSolution,
      time: time ?? this.time,
      name: name ?? this.name,
      profilePicture: profilePicture ?? this.profilePicture,
      designation: designation ?? this.designation,
      respondedFrom: respondedFrom ?? this.respondedFrom,
    );
  }
}
