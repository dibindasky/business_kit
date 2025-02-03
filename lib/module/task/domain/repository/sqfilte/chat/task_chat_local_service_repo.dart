import 'package:bizkit/module/task/domain/model/chat/file/file_model.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';

abstract class TaskChatLocalServiceRepo {
  /// [Message] insert if not present or else update
  Future<int?> insertOrUpdateMessage({required Message message});

  /// retrive [Message]s according to the limit given
  Future<List<Message>?> getMessagesWithLimit(
      {required int limit, required int offset, required String taskId});

  /// update [FileMessage] downloaded url path
  Future<int?> updateFileMessageDownloadPath(
      {required FileMessage fileMessage});

  /// update deleted field in local db as true
  Future<int?> deleteMessage({required String messageId});
}
