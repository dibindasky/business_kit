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
      locationCoordinates: (json['location_coordinates'] as List<dynamic>?)
          ?.map((e) => (e as num).toDouble())
          .toList(),
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      topPriority: json['top_priority'] as bool?,
      id: json['_id'] as String?,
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
      'location_coordinates': instance.locationCoordinates,
      'from_date': instance.fromDate,
      'to_date': instance.toDate,
      'top_priority': instance.topPriority,
      '_id': instance.id,
    };
