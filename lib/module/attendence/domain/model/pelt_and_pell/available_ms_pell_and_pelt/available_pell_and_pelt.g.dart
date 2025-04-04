// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'available_pell_and_pelt.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AvailablePellAndPelt _$AvailablePellAndPeltFromJson(
        Map<String, dynamic> json) =>
    AvailablePellAndPelt(
      shift: json['shift'] as String?,
      loginTime: json['login_time'] as String?,
      logoutTime: json['logout_time'] as String?,
      bufferTime: json['buffer_time'] as String?,
      workMode: json['work_mode'] as String?,
      isDefault: json['is_default'] as bool?,
      temporayDetails: json['temporay_details'] as bool?,
      requestedDetails: json['requested_details'] as bool?,
      locationCoordinates: (json['location_coordinates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      id: json['_id'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      topPriority: json['top_priority'] as bool?,
      locationRequired: json['location_required'] as bool?,
      expectedLocationString: json['expected_location_string'] as String?,
    );

Map<String, dynamic> _$AvailablePellAndPeltToJson(
        AvailablePellAndPelt instance) =>
    <String, dynamic>{
      'shift': instance.shift,
      'login_time': instance.loginTime,
      'logout_time': instance.logoutTime,
      'buffer_time': instance.bufferTime,
      'work_mode': instance.workMode,
      'is_default': instance.isDefault,
      'temporay_details': instance.temporayDetails,
      'requested_details': instance.requestedDetails,
      'location_coordinates': instance.locationCoordinates,
      '_id': instance.id,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'top_priority': instance.topPriority,
      'location_required': instance.locationRequired,
      'expected_location_string': instance.expectedLocationString,
    };
