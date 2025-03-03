import 'package:json_annotation/json_annotation.dart';

part 'next_action_date.g.dart';

@JsonSerializable()
class NextActionDate {
  String? date;
  String? description;
  @JsonKey(name: 'by_whom')
  String? byWhom;
  @JsonKey(name: 'id')
  String? id;
  @JsonKey(name: 'message_id')
  String? messageId;
  bool? sender;
  String? messageType;
  String? timestamp;
  String? localId;
  bool isLoadMore;
  bool? readByAll;
  String? username;

  NextActionDate({
    this.date,
    this.description,
    this.byWhom,
    this.id,
    this.messageId,
    this.sender,
    this.messageType,
    this.timestamp,
    this.localId,
    this.isLoadMore = false,
    this.readByAll = false,
  });

  factory NextActionDate.fromJson(Map<String, dynamic> json, {String? uid}) {
    final nad = json['added_next_action_date'] as Map<String, dynamic>?;
    return NextActionDate(
      date: nad != null ? nad['date'] as String? : null,
      description: nad != null ? nad['description'] as String? : null,
      byWhom: nad != null ? nad['by_whom'] as String? : null,
      id: nad != null ? nad['id'] as String? : null,
      messageId: json['message_id'] as String?,
      messageType: json['message_type'] as String?,
      timestamp: json['timestamp'] as String?,
      sender: (json['user_id'] as String?) == uid,
      localId: json['local_id'] as String?,
      isLoadMore: json['is_load_more'] as bool? ?? false,
      readByAll: json['read_by_all'] as bool? ?? false,
    );
  }

  factory NextActionDate.fromJsonAdd(Map<String, dynamic> json, {String? uid}) {
    return NextActionDate(
      date: json['date'] as String?,
      description: json['description'] as String?,
      byWhom: json['by_whom'] as String?,
      localId: json['local_id'] as String?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      if (date != null && date!.isNotEmpty) 'date': date,
      if (description != null && description!.isNotEmpty)
        'description': description,
      if (byWhom != null && byWhom!.isNotEmpty) 'by_whom': byWhom,
      if (id != null && id!.isNotEmpty) 'id': id,
      if (messageId != null && messageId!.isNotEmpty) 'message_id': messageId,
      if (sender != null) 'sender': sender,
      if (messageType != null && messageType!.isNotEmpty)
        'message_type': messageType,
      if (timestamp != null && timestamp!.isNotEmpty) 'timestamp': timestamp,
      if (localId != null && localId!.isNotEmpty) 'local_id': localId,
      if (isLoadMore != null) 'is_load_more': isLoadMore,
      if (readByAll != null) 'read_by_all': readByAll,
    };
  }

  Map<String, dynamic> toJsonAdd() {
    return {
      if (date != null && date!.isNotEmpty) 'date': date,
      if (description != null && description!.isNotEmpty)
        'description': description,
      if (byWhom != null && byWhom!.isNotEmpty) 'by_whom': byWhom,
      if (localId != null && localId!.isNotEmpty) 'local_id': localId,
    };
  }
}
