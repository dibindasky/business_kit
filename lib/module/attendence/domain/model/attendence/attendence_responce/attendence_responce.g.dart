// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendence_responce.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendenceResponce _$AttendenceResponceFromJson(Map<String, dynamic> json) =>
    AttendenceResponce(
      employeeId: json['employee_id'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      profilePicture: json['profile_picture'] as String?,
      date: json['date'] as String?,
      status: json['status'] as String?,
      attendance: json['attendance'] == null
          ? null
          : Attendance.fromJson(json['attendance'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AttendenceResponceToJson(AttendenceResponce instance) =>
    <String, dynamic>{
      'employee_id': instance.employeeId,
      'name': instance.name,
      'email': instance.email,
      'profile_picture': instance.profilePicture,
      'date': instance.date,
      'status': instance.status,
      'attendance': instance.attendance,
    };
