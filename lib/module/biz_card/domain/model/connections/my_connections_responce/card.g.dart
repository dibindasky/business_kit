// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Card _$CardFromJson(Map<String, dynamic> json) => Card(
      connectionId: json['connection_id'] as String?,
      toUser: json['to_user'] as String?,
      name: json['name'] as String?,
      toCard: json['to_card'] as String?,
      businessName: json['business_name'] as String?,
      businessDesignation: json['business_designation'] as String?,
      connectedDate: json['connected_date'] == null
          ? null
          : DateTime.parse(json['connected_date'] as String),
      imageUrl: json['image_url'],
      connectedViaQr: json['connected_via_qr'] as bool?,
      companyName: json['company_name'] as String?,
    );

Map<String, dynamic> _$CardToJson(Card instance) => <String, dynamic>{
      'connection_id': instance.connectionId,
      'to_user': instance.toUser,
      'name': instance.name,
      'to_card': instance.toCard,
      'business_name': instance.businessName,
      'business_designation': instance.businessDesignation,
      'connected_date': instance.connectedDate?.toIso8601String(),
      'image_url': instance.imageUrl,
      'connected_via_qr': instance.connectedViaQr,
      'company_name': instance.companyName,
    };
