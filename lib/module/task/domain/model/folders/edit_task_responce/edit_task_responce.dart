import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/module/task/domain/model/task/task_model/assigned_to.dart';
import 'package:json_annotation/json_annotation.dart';

part 'edit_task_responce.g.dart';

@JsonSerializable()
class EditTaskModel {
  String? title;
  String? status;
  String? description;
  List<String>? tags;
  @JsonKey(name: 'task_id')
  String? taskId;
  @JsonKey(name: 'dead_line')
  String? deadLine;
  @JsonKey(name: 'assigned_to')
  List<TaskAssignedTo>? assignedTo;
  @JsonKey(name: 'next_action_date')
  List<NextActionDate>? nextActionDate;
  @JsonKey(name: 'removed_users')
  List<String>? removedUsers;
  @JsonKey(name: 'updated_message')
  String? updatedMessage;
  @JsonKey(name: 'added_next_action_dates')
  NextActionDate? addedNextActionDate;

  EditTaskModel({
    this.title,
    this.description,
    this.tags,
    this.taskId,
    this.assignedTo,
    this.deadLine,
    this.nextActionDate,
    this.status,
    this.removedUsers,
    this.updatedMessage,
    this.addedNextActionDate,
  });

  factory EditTaskModel.fromJson(Map<String, dynamic> json) {
    // return _$EditTaskModelFromJson(json);
    return EditTaskModel(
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
  }

  // Map<String, dynamic> toJson() => _$EditTaskModelToJson(this);
  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};
    if (title != null) data['title'] = title;
    if (status != null) data['status'] = status;
    if (description != null) data['description'] = description;
    if (tags != null) data['tags'] = tags;
    if (taskId != null) data['task_id'] = taskId;
    if (deadLine != null) data['dead_line'] = deadLine;
    if (assignedTo != null) {
      data['assigned_to'] = assignedTo?.map((e) => e.toJson()).toList();
    }
    if (nextActionDate != null) {
      data['next_action_date'] =
          nextActionDate?.map((e) => e.toJsonAdd()).toList();
    }
    if (removedUsers != null) data['removed_users'] = removedUsers;
    if (updatedMessage != null) data['updated_message'] = updatedMessage;
    if (addedNextActionDate != null) {
      data['added_next_action_dates'] = addedNextActionDate?.toJsonAdd();
    }
    return data;
  }
}
