import 'package:json_annotation/json_annotation.dart';

part 'team_member.g.dart';

@JsonSerializable()
class TeamMember {
  String? name;
  String? email;
  @JsonKey(name: 'profile_picture')
  dynamic profilePicture;
  @JsonKey(name: 'employee_id')
  String? employeeId;
  @JsonKey(name: 'designation')
  String? designation;

  TeamMember(
      {this.name,
      this.email,
      this.profilePicture,
      this.employeeId,
      this.designation});

  factory TeamMember.fromJson(Map<String, dynamic> json) {
    return _$TeamMemberFromJson(json);
  }

  Map<String, dynamic> toJson() => _$TeamMemberToJson(this);

  TeamMember copyWith({
    String? name,
    String? email,
    dynamic profilePicture,
    String? employeeId,
    String? designation,
  }) {
    return TeamMember(
      name: name ?? this.name,
      email: email ?? this.email,
      profilePicture: profilePicture ?? this.profilePicture,
      employeeId: employeeId ?? this.employeeId,
      designation: designation ?? this.designation,
    );
  }
}
