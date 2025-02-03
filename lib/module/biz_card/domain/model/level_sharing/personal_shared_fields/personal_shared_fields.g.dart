// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_shared_fields.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PersonalSharedFields _$PersonalSharedFieldsFromJson(
        Map<String, dynamic> json) =>
    PersonalSharedFields(
      name: json['name'] as bool? ?? false,
      email: json['email'] as bool? ?? false,
      phone: json['phone'] as bool? ?? false,
      personalAchievements: json['personal_achievements'] as bool? ?? false,
      personalSocialMedia: json['personal_social_media'] as bool? ?? false,
      dob: json['dob'] as bool? ?? false,
      bloodGroup: json['blood_group'] as bool? ?? false,
    );

Map<String, dynamic> _$PersonalSharedFieldsToJson(
        PersonalSharedFields instance) =>
    <String, dynamic>{
      'name': instance.name,
      'email': instance.email,
      'phone': instance.phone,
      'personal_achievements': instance.personalAchievements,
      'personal_social_media': instance.personalSocialMedia,
      'dob': instance.dob,
      'blood_group': instance.bloodGroup,
    };
