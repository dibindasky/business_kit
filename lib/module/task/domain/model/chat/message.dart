import 'package:bizkit/module/task/domain/model/chat/current_location/current_location_message.dart';
import 'package:bizkit/module/task/domain/model/chat/file/file_model.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/poll.dart';
import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
import 'package:bizkit/module/task/domain/model/chat/subtask_completion/subtask_completion_message.dart';
import 'package:bizkit/module/task/domain/model/chat/text/text_message.dart';
import 'package:bizkit/module/task/domain/model/chat/time_expence/time_expence_message.dart';
import 'package:bizkit/module/task/domain/model/chat/voice/voice_model.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';

class Message {
  bool isIndicator;
  String? content;
  TextMessage? textMessage;
  Poll? poll;
  TimeExpense? timeExpence;
  FileMessage? file;
  VoiceMessage? voiceMessage;
  CurrentLocationMessage? currentLocation;
  NextActionDate? nextActionDate;
  SubtaskCompletionInfo? subtaskCompletionInfo;
  List<Reactions>? reactions;
  bool isLoadMore;
  bool deleted;
  bool? sender;
  String? messageId;
  String? messageType;
  String? timestamp;
  String? taskId;
  String? localId;
  List<AssignedToDetail>? mentions;
  String? repliedTo;
  bool isEdited;
  List<List<int>> mentionIndexes;

  Message({
    this.isIndicator = false,
    this.content,
    this.poll,
    this.textMessage,
    this.timeExpence,
    this.file,
    this.voiceMessage,
    this.currentLocation,
    this.nextActionDate,
    this.subtaskCompletionInfo,
    this.reactions,
    this.sender,
    this.messageId,
    this.isLoadMore = false,
    this.deleted = false,
    this.messageType,
    this.timestamp,
    this.taskId,
    this.localId,
    this.mentions,
    this.repliedTo,
    this.isEdited = false,
    this.mentionIndexes = const [],
  });

  // Convert a Message instance to a Map
  Map<String, dynamic> toJson() {
    return {
      'text_message': textMessage?.toJson(),
      'poll': poll?.toJson(),
      'time_expence': timeExpence?.toJson(),
      'file': file?.toJson(),
      'current_location': currentLocation?.toJson(),
      'voice': voiceMessage?.toJson(),
      'added_next_action_date': nextActionDate?.toJson(),
      'subtask_completion_info': subtaskCompletionInfo?.toJson(),
      'sender': sender,
      'message_id': messageId,
      'is_load_more': isLoadMore,
      'deleted': deleted,
      'message_type': messageType,
      'timestamp': timestamp,
      'task_id': taskId,
      'local_id': localId,
      'is_edited': isEdited,
      'reactions': reactions?.map((e) => e.toJson()).toList(),
      'mentions': mentions?.map((e) => e.toJson()).toList(),
    };
  }

  // Create a Message instance from a Map
  factory Message.fromJson(Map<String, dynamic> json, [String? uid]) {
    return Message(
      textMessage: json['text_message'] != null
          ? TextMessage.fromJson(json['text_message'] as Map<String, dynamic>)
          : null,
      poll: json['poll'] != null
          ? Poll.fromJson(json['poll'] as Map<String, dynamic>)
          : null,
      timeExpence: json['time_expence'] != null
          ? TimeExpense.fromJson(json['time_expence'] as Map<String, dynamic>)
          : null,
      file: json['file'] != null
          ? FileMessage.fromJson(json['file'] as Map<String, dynamic>)
          : null,
      voiceMessage: json['voice'] != null
          ? VoiceMessage.fromJson(json['voice'] as Map<String, dynamic>)
          : null,
      currentLocation: json['current_location'] != null
          ? CurrentLocationMessage.fromJson(
              json['current_location'] as Map<String, dynamic>)
          : null,
      nextActionDate: json['added_next_action_date'] != null
          ? NextActionDate.fromJson(
              json['added_next_action_date'] as Map<String, dynamic>)
          : null,
      subtaskCompletionInfo: json['subtask_completion_info'] != null
          ? SubtaskCompletionInfo.fromJson(
              json['subtask_completion_info'] as Map<String, dynamic>,
              uid: uid)
          : null,
      reactions: (json['reactions'] as List<dynamic>?)
          ?.map((e) => Reactions.fromJson((e as Map<String, dynamic>)))
          .toList(),
      localId: json['local_id'] as String?,
      sender: json['sender'] as bool?,
      messageId: json['message_id'] as String?,
      messageType: json['message_type'] as String?,
      timestamp: json['timestamp'] as String?,
      taskId: json['task_id'] as String?,
      isLoadMore: json['is_load_more'] as bool? ?? false,
      deleted: json['deleted'] as bool? ?? false,
      isEdited: json['is_edited'] as bool? ?? false,
      mentions: (json['mentions'] as List<dynamic>?)
          ?.map((e) => AssignedToDetail.fromJson((e as Map<String, dynamic>)))
          .toList(),
    );
  }

  // Get unique ID based on the type of message
  String? getUniqueId() {
    if (textMessage != null) {
      return textMessage?.messageId;
    } else if (poll != null) {
      return poll?.pollId;
    } else if (timeExpence != null) {
      return timeExpence?.messageId;
    } else if (file != null) {
      return file?.messageId;
    } else if (currentLocation != null) {
      return currentLocation?.messageId;
    } else if (voiceMessage != null) {
      return voiceMessage?.messageId;
    } else if (nextActionDate != null) {
      return nextActionDate?.messageId;
    }
    return null;
  }

  // Get the unique field name based on the type of message
  String? getUniqueField() {
    if (textMessage != null) {
      return 'text_message';
    } else if (poll != null) {
      return 'poll';
    } else if (timeExpence != null) {
      return 'time_expence';
    } else if (file != null) {
      return 'file';
    } else if (currentLocation != null) {
      return 'current_location';
    } else if (voiceMessage != null) {
      return 'voice';
    } else if (nextActionDate != null) {
      return 'added_next_action_date';
    }
    return null;
  }

  String getUniqueMessageId() => (messageId ?? '') + (localId ?? '');

  // Method to check if the message is a load more type
  bool get isLoadMoreMessage {
    return isLoadMore;
  }

  static const String colLocalId = 'local_id';
  static const String colLocalDbId = 'local_db_id';
  static const String colSender = 'sender';
  static const String colMessageId = 'message_id';
  static const String colIsLoadMore = 'is_load_more';
  static const String colDeleted = 'deleted';
  static const String colMessageType = 'message_type';
  static const String colTimestamp = 'timestamp';
  static const String colTaskId = 'task_id';
  static const String colIsEdited = 'is_edited';
  // static const String colTextMessage = 'text_message';
  // static const String colPoll = 'poll';
  // static const String colTimeExpense = 'time_expence';
  // static const String colFile = 'file';
  // static const String colVoiceMessage = 'voice';
  // static const String colCurrentLocation = 'current_location';
}
