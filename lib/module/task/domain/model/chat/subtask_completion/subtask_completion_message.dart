class SubtaskCompletionInfo {
  final String? messageType;
  final String? username;
  final String? profilePicture;
  final String? timestamp;
  final String? messageId;
  final bool isLoadMore;
  final bool sender;
  final String? localId;
  final bool isEdited;
  final bool readByAll;
  final String? taskId;
  final String? userId;
  final String? subtaskId;
  final String? description;
  final String? title;
  final UpdateData? updateData;

  SubtaskCompletionInfo({
    this.taskId,
    this.userId,
    this.subtaskId,
    this.updateData,
    this.messageType,
    this.username,
    this.profilePicture,
    this.timestamp,
    this.messageId,
    this.description,
    this.title,
    this.isLoadMore = false,
    this.localId,
    this.isEdited = false,
    this.readByAll = false,
    this.sender = false,
  });

  factory SubtaskCompletionInfo.fromJson(Map<String, dynamic> json,
      {String? uid}) {
    Map<String, dynamic> subTask =
        json['subtask_completion_info'] as Map<String, dynamic>;
    String? userId = subTask['user_id'] as String?;
    return SubtaskCompletionInfo(
      localId: json['local_id'] as String?,
      taskId: subTask['task_id'] as String?,
      userId: userId,
      subtaskId: subTask['subtask_id'] as String?,
      updateData: subTask['update_data'] != null
          ? UpdateData.fromJson(subTask['update_data'] as Map<String, dynamic>)
          : null,
      messageType: json['message_type'] as String?,
      title: subTask['title'] as String?,
      description: subTask['description'] as String?,
      username: json['username'] as String?,
      profilePicture: json['profile_picture'] as String?,
      timestamp: json['timestamp'] as String?,
      messageId: json['message_id'] as String?,
      isLoadMore: (json['is_load_more'] as bool?) ?? false,
      isEdited: (json['is_edited'] as bool?) ?? false,
      readByAll: (json['read_by_all'] as bool?) ?? false,
      sender: userId == uid,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'task_id': taskId,
      'user_id': userId,
      'subtask_id': subtaskId,
      'update_data': updateData?.toJson(),
      'message_type': messageType,
      'username': username,
      'profile_picture': profilePicture,
      'description': description,
      'title': title,
      'timestamp': timestamp,
      'message_id': messageId,
      'is_load_more': isLoadMore,
      'local_id': localId,
      'is_edited': isEdited,
      'read_by_all': readByAll,
      'sender': sender,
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
