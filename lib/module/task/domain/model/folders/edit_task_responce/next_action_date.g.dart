// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_action_date.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NextActionDate _$NextActionDateFromJson(Map<String, dynamic> json) =>
    NextActionDate(
      date: json['date'] as String?,
      description: json['description'] as String?,
      byWhom: json['by_whom'] as String?,
      id: json['id'] as String?,
      messageId: json['message_id'] as String?,
      sender: json['sender'] as bool?,
      messageType: json['messageType'] as String?,
      timestamp: json['timestamp'] as String?,
      localId: json['localId'] as String?,
      isLoadMore: json['isLoadMore'] as bool? ?? false,
      readByAll: json['readByAll'] as bool? ?? false,
    )..username = json['username'] as String?;

Map<String, dynamic> _$NextActionDateToJson(NextActionDate instance) =>
    <String, dynamic>{
      'date': instance.date,
      'description': instance.description,
      'by_whom': instance.byWhom,
      'id': instance.id,
      'message_id': instance.messageId,
      'sender': instance.sender,
      'messageType': instance.messageType,
      'timestamp': instance.timestamp,
      'localId': instance.localId,
      'isLoadMore': instance.isLoadMore,
      'readByAll': instance.readByAll,
      'username': instance.username,
    };
