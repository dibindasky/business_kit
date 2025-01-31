class SubtaskCompletionInfo {
  final String? taskId;
  final String? userId;
  final String? subtaskId;
  final UpdateData? updateData;

  SubtaskCompletionInfo({
    this.taskId,
    this.userId,
    this.subtaskId,
    this.updateData,
  });

  factory SubtaskCompletionInfo.fromJson(Map<String, dynamic> json) {
    return SubtaskCompletionInfo(
      taskId: json['task_id'] as String?,
      userId: json['user_id'] as String?,
      subtaskId: json['subtask_id'] as String?,
      updateData: json['update_data'] != null
          ? UpdateData.fromJson(json['update_data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'task_id': taskId,
      'user_id': userId,
      'subtask_id': subtaskId,
      'update_data': updateData?.toJson(),
    };
  }
}

class UpdateData {
  final bool? isCompleted;
  final String? totalTimeTaken;
  final String? duration;

  UpdateData({
    this.isCompleted,
    this.totalTimeTaken,
    this.duration,
  });

  factory UpdateData.fromJson(Map<String, dynamic> json) {
    return UpdateData(
      isCompleted: json['is_completed'] as bool?,
      totalTimeTaken: json['total_time_taken'] as String?,
      duration: json['duration'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_completed': isCompleted,
      'total_time_taken': totalTimeTaken,
      'duration': duration,
    };
  }
}
