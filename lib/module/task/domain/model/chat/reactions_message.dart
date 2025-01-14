class Reactions {
  final String? emoji;
  final String? userId;
  final String? reactedTime;
  final String? name;
  final String? profilePicture;

  Reactions({
    this.emoji,
    this.userId,
    this.reactedTime,
    this.name,
    this.profilePicture,
  });

  factory Reactions.fromJson(Map<String, dynamic> json) {
    return Reactions(
      emoji: json['emogi'] as String?,
      userId: json['user_id'] as String?,
      reactedTime: json['reacted_time'] as String?,
      name: json['name'] as String?,
      profilePicture: json['profile_picture'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'emogi': emoji,
      'user_id': userId,
      'reacted_time': reactedTime,
      'name': name,
      'profile_picture': profilePicture,
    };
  }

  static const String colLocalId = 'local_id';
  static const String colLocalDbId = 'local_db_id';
  static const String colEmoji = 'emogi';
  static const String colUserId = 'user_id';
  static const String colUserName = 'name';
  static const String colReactedTime = 'reacted_time';
  static const String colProfilePicture = 'profile_picture';
  static const String colTaskId = 'task_id';
  static const String colMessageId = 'task_message_id';
  static const String colCurrentUserId = 'current_uid';
}
