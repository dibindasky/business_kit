// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_shared_fields.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BusinessSharedFields _$BusinessSharedFieldsFromJson(
        Map<String, dynamic> json) =>
    BusinessSharedFields(
      businessCategory: json['business_category'] as bool? ?? false,
      designation: json['designation'] as bool? ?? true,
      product: json['product'] as bool? ?? false,
      businessAchievements: json['business_achievements'] as bool? ?? false,
      businessSocialMedia: json['business_social_media'] as bool? ?? false,
      branchOffices: json['branch_offices'] as bool? ?? false,
      brochure: json['brochure'] as bool? ?? false,
      businessLogo: json['business_logo'] as bool? ?? false,
      bankDetails: json['bank_details'] as bool? ?? false,
      logoStory: json['logo_story'] as bool? ?? false,
    );

Map<String, dynamic> _$BusinessSharedFieldsToJson(
        BusinessSharedFields instance) =>
    <String, dynamic>{
      'business_category': instance.businessCategory,
      'designation': instance.designation,
      'product': instance.product,
      'business_achievements': instance.businessAchievements,
      'business_social_media': instance.businessSocialMedia,
      'branch_offices': instance.branchOffices,
      'brochure': instance.brochure,
      'business_logo': instance.businessLogo,
      'bank_details': instance.bankDetails,
      'logo_story': instance.logoStory,
    };
