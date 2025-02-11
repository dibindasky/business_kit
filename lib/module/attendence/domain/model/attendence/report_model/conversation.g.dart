// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Conversation _$ConversationFromJson(Map<String, dynamic> json) => Conversation(
      reportedFrom: json['reported_from'] as String?,
      reportOrSolution: json['report_or_solution'] as String?,
      time:
          json['time'] == null ? null : DateTime.parse(json['time'] as String),
      name: json['name'] as String?,
      profilePicture: json['profile_picture'] as String?,
      designation: json['designation'] as String?,
      respondedFrom: json['responded_from'] as String?,
    );

Map<String, dynamic> _$ConversationToJson(Conversation instance) =>
    <String, dynamic>{
      'reported_from': instance.reportedFrom,
      'report_or_solution': instance.reportOrSolution,
      'time': instance.time?.toIso8601String(),
      'name': instance.name,
      'profile_picture': instance.profilePicture,
      'designation': instance.designation,
      'responded_from': instance.respondedFrom,
    };
