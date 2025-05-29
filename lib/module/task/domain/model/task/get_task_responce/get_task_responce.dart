import 'dart:developer';
import 'dart:ui';

import 'package:bizkit/module/task/domain/model/task/get_task_responce/created_user_details.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/recent_visit_log.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/visit_log.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:json_annotation/json_annotation.dart';

import '../next_action_date_responce/next_action_date_responce.dart';
import 'assigned_to_detail.dart';
import 'attachment.dart';
import 'sub_task.dart';

part 'get_task_responce.g.dart';

@JsonSerializable()
class GetTaskResponce {
  // Local ID
  int? localId;

  String? taskType;
  bool? spotlightOn;
  bool? isPinned;

  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'created_by')
  String? createdBy;
  String? title;
  String? description;
  @JsonKey(name: 'priority_level')
  String? priorityLevel;
  @JsonKey(name: 'recurrent_task')
  bool? recurrentTask;
  @JsonKey(name: 'is_completed')
  bool? isCompleted;

  /// [isOwned] is find by checking the [createdBy] and [uid] to check if the task is owned by the user,
  /// checking happens in the [GetTaskResponce.fromJson] method.
  @JsonKey(name: 'is_owned')
  bool? isOwned;
  @JsonKey(name: 'dead_line')
  String? deadLine;
  @JsonKey(name: 'is_killed')
  bool? isKilled;
  List<String>? tags;
  List<Attachment>? attachments;
  @JsonKey(name: 'sub_task')
  List<SubTask>? subTask;
  @JsonKey(name: 'created_at')
  String? createdAt;
  String status;
  @JsonKey(name: 'created_user_details')
  CreatedUserDetails? createdUserDetails;
  @JsonKey(name: 'assigned_to_details')
  List<AssignedToDetail>? assignedToDetails;
  @JsonKey(name: 'total_time')
  int? totalTime;
  @JsonKey(name: 'total_expense')
  int? totalExpense;

  /// will return the [recentVisitLogs] that with in 48 hours form the [GetTaskResponce.fromJson] method
  /// in response all last 3 visit logs will be there
  @JsonKey(name: 'recent_visit_logs')
  List<RecentVisitLog>? recentVisitLogs;
  @JsonKey(name: 'next_action_date')
  List<NextActionDateResponce>? nextActionDate;
  @JsonKey(name: 'visit_logs')
  List<VisitLog>? visitLogs;
  @JsonKey(name: 'updated_at')
  String? updatedAt;
  @JsonKey(name: 'updated_field')
  String? updatedField;

  GetTaskResponce({
    this.id,
    this.createdBy,
    this.title,
    this.description,
    this.priorityLevel,
    this.recurrentTask,
    this.isCompleted,
    this.deadLine,
    this.isKilled,
    this.tags,
    this.attachments,
    this.subTask,
    this.createdAt,
    this.status = '0',
    this.isOwned,
    this.assignedToDetails,
    this.totalExpense,
    this.totalTime,
    this.createdUserDetails,
    this.recentVisitLogs,
    this.visitLogs,
    this.nextActionDate,
    this.updatedAt,
    this.updatedField,
    this.isPinned,
    this.localId,
    this.spotlightOn,
    this.taskType,
  });

  factory GetTaskResponce.fromJson(Map<String, dynamic> json,
      {required String? uid}) {
    GetTaskResponce task = GetTaskResponce(
      id: json['_id'] as String?,
      createdBy: json['created_by'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      priorityLevel: json['priority_level'] as String?,
      recurrentTask: json['recurrent_task'] as bool?,
      isCompleted: json['is_completed'] as bool?,
      deadLine: json['dead_line'] as String?,
      isKilled: json['is_killed'] as bool?,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList(),
      attachments: (json['attachments'] as List<dynamic>?)
          ?.map((e) => Attachment.fromJson(e as Map<String, dynamic>))
          .toList(),
      subTask: (json['sub_task'] as List<dynamic>?)
          ?.map((e) => SubTask.fromJson(e as Map<String, dynamic>))
          .toList(),
      createdAt: json['created_at'] as String?,
      status: (json['status'] as String?) ?? '0',
      // isOwned: json['is_owned'] as bool?,
      isOwned: (json['created_by'] as String?) == uid,
      assignedToDetails: (json['assigned_to_details'] as List<dynamic>?)
          ?.map((e) => AssignedToDetail.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalExpense: json['total_expense'] as int?,
      totalTime: json['total_time'] as int?,
      createdUserDetails: json['created_user_details'] == null
          ? null
          : CreatedUserDetails.fromJson(
              json['created_user_details'] as Map<String, dynamic>),
      recentVisitLogs: (json['recent_visit_logs'] as List<dynamic>?)
          ?.map((e) => RecentVisitLog.fromJson(e as Map<String, dynamic>))
          .where((log) {
        if (log.time == null) return false;
        final logTime = DateTime.tryParse(log.time!);
        if (logTime == null) return false;
        return DateTime.now().difference(logTime).inHours <= 48;
      }).toList(),
      visitLogs: (json['visit_logs'] as List<dynamic>?)
          ?.map((e) => VisitLog.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextActionDate: (json['next_action_date'] as List<dynamic>?)
          ?.map(
              (e) => NextActionDateResponce.fromJson(e as Map<String, dynamic>))
          .toList(),
      updatedAt: json['updated_at'] as String?,
      updatedField: json['updated_field'] as String?,
      taskType: json['task_type'] as String?,
      spotlightOn: json['spotlight_on'] != null
          ? (json['spotlight_on'] as bool)
          : (json['task_spotlight_on'] as bool?),
      isPinned: json['task_is_pinned'] as bool?,
    )..localId = json['localId'] as int?;
    // ..taskType = json['taskType'] as String?
    // ..spotlightOn = json['spotlightOn'] as bool?
    // ..isPinned = json['isPinned'] as bool?;
    // add creater to assignes/participants
    List<AssignedToDetail> assignedUsers = task.assignedToDetails ?? [];
    assignedUsers.insert(
        0,
        AssignedToDetail(
            id: task.createdUserDetails?.id ?? '',
            name: task.createdUserDetails?.name ?? '',
            profilePicture: task.createdUserDetails?.profilePicture ?? '',
            userId: task.createdUserDetails?.id ?? ''));
    return task.copyWith(assignedToDetails: assignedUsers);
  }

  Map<String, dynamic> toJson() => _$GetTaskResponceToJson(this);
  GetTaskResponce copyWith(
      {
      // int? localId,
      String? taskType,
      bool? spotlightOn,
      bool? isPinned,
      String? id,
      String? createdBy,
      String? title,
      String? description,
      String? priorityLevel,
      bool? recurrentTask,
      bool? isCompleted,
      bool? isOwned,
      String? deadLine,
      bool? isKilled,
      List<String>? tags,
      List<Attachment>? attachments,
      List<SubTask>? subTask,
      String? createdAt,
      String? status,
      CreatedUserDetails? createdUserDetails,
      List<AssignedToDetail>? assignedToDetails,
      int? totalTime,
      int? totalExpense,
      List<RecentVisitLog>? recentVisitLogs,
      List<NextActionDateResponce>? nextActionDate,
      List<VisitLog>? visitLogs,
      String? updatedAt,
      String? updatedField}) {
    return GetTaskResponce(
      // localId: localId ?? this.localId,
      taskType: taskType ?? this.taskType,
      spotlightOn: spotlightOn ?? this.spotlightOn,
      isPinned: isPinned ?? this.isPinned,
      id: id ?? this.id,
      createdBy: createdBy ?? this.createdBy,
      title: title ?? this.title,
      description: description ?? this.description,
      priorityLevel: priorityLevel ?? this.priorityLevel,
      recurrentTask: recurrentTask ?? this.recurrentTask,
      isCompleted: isCompleted ?? this.isCompleted,
      isOwned: isOwned ?? this.isOwned,
      deadLine: deadLine ?? this.deadLine,
      isKilled: isKilled ?? this.isKilled,
      tags: tags ?? this.tags,
      attachments: attachments ?? this.attachments,
      subTask: subTask ?? this.subTask,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
      createdUserDetails: createdUserDetails ?? this.createdUserDetails,
      assignedToDetails: assignedToDetails ?? this.assignedToDetails,
      totalTime: totalTime ?? this.totalTime,
      totalExpense: totalExpense ?? this.totalExpense,
      recentVisitLogs: recentVisitLogs ?? this.recentVisitLogs,
      nextActionDate: nextActionDate ?? this.nextActionDate,
      visitLogs: visitLogs ?? this.visitLogs,
      updatedAt: updatedAt ?? this.updatedAt,
      updatedField: updatedField ?? this.updatedField,
    );
  }

  bool equals(GetTaskResponce other) {
    return localId == other.localId &&
        taskType == other.taskType &&
        spotlightOn == other.spotlightOn &&
        isPinned == other.isPinned &&
        id == other.id &&
        createdBy == other.createdBy &&
        title == other.title &&
        description == other.description &&
        priorityLevel == other.priorityLevel &&
        recurrentTask == other.recurrentTask &&
        isCompleted == other.isCompleted &&
        isOwned == other.isOwned &&
        deadLine == other.deadLine &&
        isKilled == other.isKilled &&
        _compareStringLists(tags, other.tags) &&
        _compareAttachmentLists(attachments, other.attachments) &&
        _compareSubTaskLists(subTask, other.subTask) &&
        createdAt == other.createdAt &&
        status == other.status &&
        _compareCreatedUserDetails(
            createdUserDetails, other.createdUserDetails) &&
        _compareAssignedToDetailLists(
            assignedToDetails, other.assignedToDetails) &&
        totalTime == other.totalTime &&
        totalExpense == other.totalExpense;
  }

  bool _compareStringLists(List<String>? list1, List<String>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null || list1.length != list2.length) {
      return false;
    }
    return list1.toSet().difference(list2.toSet()).isEmpty;
  }

  bool _compareAttachmentLists(
      List<Attachment>? list1, List<Attachment>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null || list1.length != list2.length) {
      return false;
    }

    final map1 = {
      for (var attachmetList1 in list1)
        attachmetList1.attachment: attachmetList1
    };
    final map2 = {
      for (var attachmetList1 in list2)
        attachmetList1.attachment: attachmetList1
    };
    if (map1.length != map2.length) return false;
    for (var key in map1.keys) {
      if (!map2.containsKey(key)) return false;
      if (!map2[key]!.equals(map1[key]!)) return false;
    }
    return true;
  }

  bool _compareSubTaskLists(List<SubTask>? list1, List<SubTask>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null || list1.length != list2.length) {
      return false;
    }

    final map1 = {
      for (var subTaskListItem in list1) subTaskListItem.id: subTaskListItem
    };
    final map2 = {
      for (var subTaskListItem in list2) subTaskListItem.id: subTaskListItem
    };
    if (map1.length != map2.length) return false;
    for (var key in map1.keys) {
      if (!map2.containsKey(key)) return false;
      if (!map2[key]!.equals(map1[key]!)) return false;
    }
    return true;
  }

  bool _compareAssignedToDetailLists(
      List<AssignedToDetail>? list1, List<AssignedToDetail>? list2) {
    if (list1 == null && list2 == null) return true;
    if (list1 == null || list2 == null || list1.length != list2.length) {
      return false;
    }

    final map1 = {
      for (var assignedToDetailsItem in list1)
        assignedToDetailsItem.userId: assignedToDetailsItem
    };
    final map2 = {
      for (var assignedToDetailsItem in list2)
        assignedToDetailsItem.userId: assignedToDetailsItem
    };
    if (map1.length != map2.length) return false;
    for (var key in map1.keys) {
      if (!map2.containsKey(key)) return false;
      if (!map2[key]!.equals(map1[key]!)) return false;
    }
    return true;
  }

  bool _compareCreatedUserDetails(
      CreatedUserDetails? user1, CreatedUserDetails? user2) {
    if (user1 == null && user2 == null) return true;
    if (user1 == null || user2 == null) return false;

    return user1.equals(user2);
  }

  // Task module - [ Method for spotlight color changing ]
  Color taskSpotLightColorChanger() {
    if (deadLine == null || createdAt == null) {
      log('Invalid date(s): deadLine=$deadLine, createdAt=$createdAt',
          name: 'TaskContainer');
      return kneon;
    }

    try {
      final int first =
          DateTimeFormater.calculateDifferenceInHours(deadLine!, createdAt!);
      final int second = DateTimeFormater.calculateDifferenceInHours(
          deadLine!, DateTime.now().toString());

      if (first < second) return kred;
      final int part = (first / 3).round();
      if ((part * 2) <= second) {
        return leaveBorderClr;
      } else if (part <= second) {
        return kneon;
      } else {
        return kblue;
      }
    } catch (e) {
      // log('Error calculating difference in hours: $e', name: 'TaskContainer');
      return kneon;
    }
  }

  static const colTaskLocalId = 'task_local_id';

  static const colUserId = 'user_id';

  static const colTaskId = 'task_id';
  static const colTaskCreatedBy = 'task_created_by';
  static const colTaskTitle = 'task_title';
  static const colTaskDescription = 'task_description';
  static const colTaskPriorityLevel = 'task_priority_level';
  static const colTaskRecurrentTask = 'task_recurrent_task';
  static const colTaskIsCompleted = 'task_is_completed';
  static const colTaskIsOwned = 'task_is_owned';
  static const colTaskDeadLine = 'task_dead_line';
  static const colTaskIsKilled = 'task_is_killed';
  static const colTaskTags = 'task_tags';
  static const colTaskCreatedAt = 'task_created_at';
  static const colTaskStatus = 'task_status';
  static const colNextActionDate = 'task_next_action_date';
  static const colNextActionDateDescription =
      'task_next_action_date_description';

  /// [ Task created user details ]
  static const colTaskCreatedUserId = 'task_created_user_id';
  static const colTaskCreatedUsername = 'task_created_username';
  static const colTaskCreatedUserProfilePic =
      'task_created_user_profile_picture';

  static const colTaskTotalTime = 'task_total_time';
  static const colTaskTotalExpense = 'task_total_expense';

  static const colTaskType = 'task_type';
  static const colTaskSpotlightOn = 'task_spotlight_on';
  static const colTaskIsPinned = 'task_is_pinned';
}
