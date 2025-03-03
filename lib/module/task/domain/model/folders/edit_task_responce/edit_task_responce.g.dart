// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_task_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EditTaskModel _$EditTaskModelFromJson(Map<String, dynamic> json) =>
    EditTaskModel(
      title: json['title'] as String?,
      description: json['description'] as String?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      taskId: json['task_id'] as String?,
      assignedTo: (json['assigned_to'] as List<dynamic>?)
          ?.map((e) => TaskAssignedTo.fromJson(e as Map<String, dynamic>))
          .toList(),
      deadLine: json['dead_line'] as String?,
      nextActionDate: (json['next_action_date'] as List<dynamic>?)
          ?.map((e) => NextActionDate.fromJsonAdd(e as Map<String, dynamic>))
          .toList(),
      status: json['status'] as String?,
      removedUsers: (json['removed_users'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      updatedMessage: json['updated_message'] as String?,
      addedNextActionDate: json['added_next_action_dates'] == null
          ? null
          : NextActionDate.fromJsonAdd(
              json['added_next_action_dates'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$EditTaskModelToJson(EditTaskModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'status': instance.status,
      'description': instance.description,
      'tags': instance.tags,
      'task_id': instance.taskId,
      'dead_line': instance.deadLine,
      'assigned_to': instance.assignedTo,
      'next_action_date': instance.nextActionDate,
      'removed_users': instance.removedUsers,
      'updated_message': instance.updatedMessage,
      'added_next_action_dates': instance.addedNextActionDate,
    };
