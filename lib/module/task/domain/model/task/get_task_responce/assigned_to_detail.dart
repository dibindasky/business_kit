import 'package:json_annotation/json_annotation.dart';

part 'assigned_to_detail.g.dart';

@JsonSerializable()
class AssignedToDetail {
  // Local ID
  int? localId;
  @JsonKey(name: 'user')
  String? userId;
  @JsonKey(name: '_id')
  String? id;
  String? name;
  @JsonKey(name: 'is_accepted')
  String? isAccepted;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;

  AssignedToDetail(
      {this.userId,
      this.name,
      this.isAccepted,
      this.profilePicture,
      this.id,
      this.localId});

  factory AssignedToDetail.fromJson(Map<String, dynamic> json) {
    final id = (json['user'] as String?) ?? (json['_id'] as String?);
    return AssignedToDetail(
        userId: id,
        id: id,
        name: json['name'] as String?,
        isAccepted: json['is_accepted'] as String?,
        profilePicture: json['profile_picture'] as String?,
        localId: json['localId'] as int?);
  }

  Map<String, dynamic> toJson() => _$AssignedToDetailToJson(this);

  // equals function to compare AssignedToDetail objects
  bool equals(AssignedToDetail other) {
    return userId == other.userId &&
        id == other.id &&
        name == other.name &&
        profilePicture == other.profilePicture &&
        isAccepted == other.isAccepted;
  }

  AssignedToDetail copyWith({
    String? userId,
    String? id,
    String? name,
    String? isAccepted,
    String? profilePicture,
  }) {
    final uid = userId ?? id;
    return AssignedToDetail(
      userId: uid ?? this.userId,
      id: uid ?? this.id,
      name: name ?? this.name,
      isAccepted: isAccepted ?? this.isAccepted,
      profilePicture: profilePicture ?? this.profilePicture,
    );
  }

  static const colTaskAssignedToDetailLocalId =
      'task_assigned_to_detail_local_id';

  static const colTaskId = 'task_id';
  static const colUserId = 'user_id';

  static const colTaskAssignedToDetailUserId =
      'task_assigned_to_detail_user_id';
  static const colTaskAssignedToDetailUserName =
      'task_assigned_to_detail_username';
  static const colTaskAssignedToDetailIsAccepted =
      'task_assigned_to_detail_is_accepted';

  static const ccolTaskAssignedToDetailReferenceId =
      'task_assigned_to_detail_reference_id ';
}
