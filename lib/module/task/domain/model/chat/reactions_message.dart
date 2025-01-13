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
      userId: json['userId'] as String?,
      reactedTime: json['reactedTime'] as String?,
      name: json['name'] as String?,
      profilePicture: json['profilePicture'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'emogi': emoji,
      'userId': userId,
      'reactedTime': reactedTime,
      'name': name,
      'profilePicture': profilePicture,
    };
  }

  static const String colLocalId = 'local_id';
  static const String colEmoji = 'emogi';
  static const String colUserId = 'userId';
  static const String colUserName = 'name';
  static const String colReactedTime = 'reactedTime';
  static const String colProfilePicture = 'profilePicture';
}
