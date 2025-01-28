import 'package:json_annotation/json_annotation.dart';

part 'personal_shared_fields.g.dart';

@JsonSerializable()
class PersonalSharedFields {
  bool? name;
  bool? email;
  bool? phone;
  @JsonKey(name: 'personal_achievements')
  bool? personalAchievements;
  @JsonKey(name: 'personal_social_media')
  bool? personalSocialMedia;
  bool? dob;
  @JsonKey(name: 'blood_group')
  bool? bloodGroup;

  PersonalSharedFields({
    this.name = false,
    this.email = false,
    this.phone = false,
    this.personalAchievements = false,
    this.personalSocialMedia = false,
    this.dob = false,
    this.bloodGroup = false,
  });

  factory PersonalSharedFields.fromJson(Map<String, dynamic> json) {
    // return _$PersonalSharedFieldsFromJson(json);
    return PersonalSharedFields(
      name: (json['name'] as bool?) ?? false,
      email: (json['email'] as bool?) ?? false,
      phone: (json['phone'] as bool?) ?? false,
      personalAchievements: (json['personal_achievements'] as bool?) ?? false,
      personalSocialMedia: (json['personal_social_media'] as bool?) ?? false,
      dob: (json['dob'] as bool?) ?? false,
      bloodGroup: (json['blood_group'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() => _$PersonalSharedFieldsToJson(this);
  PersonalSharedFields copyWith({
    bool? name,
    bool? email,
    bool? phone,
    bool? personalAchievements,
    bool? personalSocialMedia,
    bool? dob,
    bool? bloodGroup,
  }) {
    return PersonalSharedFields(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      personalAchievements: personalAchievements ?? this.personalAchievements,
      personalSocialMedia: personalSocialMedia ?? this.personalSocialMedia,
      dob: dob ?? this.dob,
      bloodGroup: bloodGroup ?? this.bloodGroup,
    );
  }

  bool checkBoolValue() {
    return (name ?? false) ||
        (email ?? false) ||
        (personalAchievements ?? false) ||
        (personalSocialMedia ?? false) ||
        (phone ?? false) ||
        (bloodGroup ?? false) ||
        (dob ?? false);
  }
}
