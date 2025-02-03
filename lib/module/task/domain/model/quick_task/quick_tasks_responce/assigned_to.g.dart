// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assigned_to.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QuickTaskAssignedToResponce _$QuickTaskAssignedToResponceFromJson(
        Map<String, dynamic> json) =>
    QuickTaskAssignedToResponce(
      userId: json['user_id'] as String?,
      name: json['name'] as String?,
      profilePicture: json['profile_picture'],
      status: json['status'] as String?,
    )..localId = json['localId'] as int?;

Map<String, dynamic> _$QuickTaskAssignedToResponceToJson(
        QuickTaskAssignedToResponce instance) =>
    <String, dynamic>{
      'localId': instance.localId,
      'user_id': instance.userId,
      'name': instance.name,
      'status': instance.status,
      'profile_picture': instance.profilePicture,
    };
