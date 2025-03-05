import 'package:json_annotation/json_annotation.dart';

part 'reminder.g.dart';

@JsonSerializable()
class Reminder {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'reminder_id')
  String? reminderId;
  @JsonKey(name: 'user_id')
  String? userId;
  @JsonKey(name: 'card_id')
  String? cardId;
  String? venue;
  String? occasion;
  @JsonKey(name: 'reminder_date')
  String? reminderDate;
  @JsonKey(name: 'profile_picture')
  String? profilePicture;
  String? description;
  @JsonKey(name: 'meeting_label')
  String? meetingLabel;
  @JsonKey(name: 'owner_name')
  String? ownerName;

  Reminder({
    this.id,
    this.userId,
    this.cardId,
    this.venue,
    this.occasion,
    this.reminderDate,
    this.profilePicture,
    this.description,
    this.meetingLabel,
    this.ownerName,
    this.reminderId,
  });

  factory Reminder.fromJson(Map<String, dynamic> json) {
    return Reminder(
      id: json['_id'] as String?,
      reminderId: json['reminder_id'] as String?,
      userId: json['user_id'] as String?,
      cardId: json['card_id'] as String?,
      venue: json['venue'] as String?,
      occasion: json['occasion'] as String?,
      reminderDate: (json['reminder_date'] as String?),
      profilePicture: json['profile_picture'] as String?,
      description: json['description'] as String?,
      meetingLabel: json['meeting_label'] as String?,
      ownerName: json['owner_name'] as String?,
    );
  }

  Map<String, dynamic> toJson() => _$ReminderToJson(this);

  Reminder copyWith({
    String? id,
    String? reminderId,
    String? userId,
    String? cardId,
    String? venue,
    String? occasion,
    String? reminderDate,
    String? profilePicture,
    String? description,
    String? meetingLabel,
    String? ownerName,
  }) {
    return Reminder(
      id: id ?? this.id,
      reminderId: reminderId ?? this.reminderId,
      userId: userId ?? this.userId,
      cardId: cardId ?? this.cardId,
      venue: venue ?? this.venue,
      occasion: occasion ?? this.occasion,
      reminderDate: reminderDate ?? this.reminderDate,
      profilePicture: profilePicture ?? this.profilePicture,
      description: description ?? this.description,
      meetingLabel: meetingLabel ?? this.meetingLabel,
      ownerName: ownerName ?? this.ownerName,
    );
  }
}
