import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:math' as math;

import 'package:bizkit/core/api_endpoints/socket_endpoints.dart';
import 'package:bizkit/core/dipendency/di/dipendency_injection.dart';
import 'package:bizkit/core/model/image/image_model.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/domain/model/chat/current_location/current_location_message.dart';
import 'package:bizkit/module/task/domain/model/chat/date_range_message.dart';
import 'package:bizkit/module/task/domain/model/chat/file/file_model.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/poll_answer.dart';
import 'package:bizkit/module/task/domain/model/chat/reactions_message.dart';
import 'package:bizkit/module/task/domain/model/chat/subtask_completion/subtask_completion_message.dart';
import 'package:bizkit/module/task/domain/model/chat/voice/voice_model.dart';
import 'package:bizkit/module/task/domain/model/folders/edit_task_responce/next_action_date.dart';
import 'package:bizkit/module/task/domain/model/task/get_single_task_model/get_single_task_model.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/create_poll.dart';
import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/poll.dart';
import 'package:bizkit/module/task/domain/model/chat/text/text_message.dart';
import 'package:bizkit/module/task/domain/model/chat/time_expence/time_expence_creation.dart';
import 'package:bizkit/module/task/domain/model/chat/time_expence/time_expence_message.dart';
import 'package:bizkit/module/task/domain/model/chat/poll/vote_poll.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/module/task/domain/repository/sqfilte/chat/task_chat_local_service_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/packages/path_provider/path_provider.dart';
import 'package:bizkit/packages/pdf/pdf_picker.dart';
import 'package:bizkit/packages/sound/just_audio.dart';
import 'package:bizkit/packages/sound/sound_manager.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/service/web_socket_service/web_socket_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/debouncer/debouncer.dart';
import 'package:bizkit/utils/image_picker/image_picker.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/url_launcher/url_launcher_functions.dart';
import 'package:bizkit/utils/validators/validators.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

class ChatController extends GetxController {
  final TextEditingController controller = TextEditingController();
  final ScrollController chatScrollController = ScrollController();
  final PathProvider pathProvider = PathProvider();
  SoundManager soundManager = SoundManager();
  AudioPlayerHandler audioPlayerHandler = AudioPlayerHandler();
  late WebSocketService webSocketService;

  /// task chat local db service model
  final TaskChatLocalServiceRepo taskChatLocalService =
      getIt<TaskChatLocalServiceRepo>();

  /// chat messages list
  RxList<Message> messages = <Message>[].obs;
  String _error = '';

  /// selected messages
  RxList<Message> selectedMessages = <Message>[].obs;

  /// last message received from server
  /// can be used for paginarion
  Message? lastServerMesssage;

  /// currently active chat task id
  String chatTaskId = '';

  /// messages first loading or not
  bool firstLoad = true;

  /// current loaction fetching loading
  RxBool currentLocationFetching = false.obs;

  /// socket connection loading
  RxBool connectionLoading = false.obs;

  RxBool noMessage = false.obs;

  RxBool messageLoadedLoading = false.obs;
  RxBool errorMessageLoadedLoading = false.obs;

  /// connected to socket or not
  RxBool connected = false.obs;

  /// loading for more messages history
  RxBool loadMoreLoading = false.obs;

  /// audio is been currently recording or not
  RxBool isRecording = false.obs;

  /// recorded base64 audio
  RxString recordedAudio = ''.obs;

  /// recorded audio is playing or not
  RxBool isPlaying = false.obs;

  /// recorded audio is paused or not
  RxBool isPaused = false.obs;

  /// used to store the current location for sending location
  RxList<double> currentLocationLatLong = <double>[].obs;

  /// current location name
  RxString currentLocation = ''.obs;

  /// images before sending
  RxList<ImageModel> loadedImages = <ImageModel>[].obs;

  /// record Duration
  RxInt recordDuration = 0.obs;
  RxInt recordDurationinMilliSeconds = 0.obs;

  /// recorder current positon
  RxInt playBackPosition = 0.obs;

  /// timer for audio
  late Timer recordTimer;

  /// currently active poll details
  Rx<Poll> pollDetail = Poll().obs;

  // current user id
  String _uid = '';

  RxString playingAuioId = ''.obs;

  /// file download messages ids
  RxList<String> downloadingMessagesFilesId = <String>[].obs;

  Debouncer debouncer = Debouncer(milliseconds: 500);
  Debouncer joinedAndLeftebouncer = Debouncer(
    milliseconds: 3000,
  );

  /// debouncer responsible for calling deleted message updation
  Debouncer deleteCallDebouncer = Debouncer(milliseconds: 200);

  /// from date for calling deleted messages
  String deletedFromDate = '';

  /// to date for calling deleted messages
  String deletedToDate = '';

  /// online users list in chat
  RxList<AssignedToDetail> chatOnlineUsers = <AssignedToDetail>[].obs;

  /// last joined user in chat
  Rx<AssignedToDetail>? joinedUser = AssignedToDetail().obs;

  /// last left user from chat
  Rx<AssignedToDetail>? leftUser = AssignedToDetail().obs;

  Rx<AssignedToDetail>? userTyping = AssignedToDetail().obs;
  Rx<AssignedToDetail>? userRecording = AssignedToDetail().obs;
  // Define the AppPermissionStatus enum

  /// used to show the message date seperation, where to show the date
  Map<String, DateTopMessage> dateRangeSetter = {};

  /// users to mention in message
  RxList<String> mentionedUserIds = <String>[].obs;

  /// show mension list for typing message
  RxList<AssignedToDetail> showMentionList = <AssignedToDetail>[].obs;

  /// mention map list
  Map<String, AssignedToDetail> mentionsMap = <String, AssignedToDetail>{};

  /// last @ index
  int? lastAtIndex;

  /// Tracks mention positions and users
  List<MentionData> mentionTracker = [];

  /// last typed text will reflect on each user interaction
  String lastTypedText = '';

  /// current cursor positon of user
  int cursorPosition = 0;

  /// message for edit
  Message? editingMessage;

  /// connect to the channel with task id and handle the messages form the channel
  void connectChannel(BuildContext context, {required String? taskId}) async {
    final token = await SecureStorage.getToken();
    final accessToken = token.accessToken ?? '';
    _uid = token.uid ?? '';
    _error = '';
    connectionLoading.value = true;
    messageLoadedLoading.value = true;
    errorMessageLoadedLoading.value = false;
    loadMoreLoading.value = false;
    noMessage.value = false;
    chatTaskId = taskId ?? '';
    chatScrollController.addListener(() {
      checkLoading();
    });
    soundManager = SoundManager();
    selectedMessages.value = [];
    showMentionList.clear();
    mentionsMap.clear();
    mentionTracker.clear();
    controller.clear();
    lastTypedText = '';
    lastAtIndex = null;
    cursorPosition = 0;
    editingMessage = null;
    dateRangeSetter = {};
    isPlaying.value = false;
    isPaused.value = false;
    recordedAudio.value = '';
    // firstLoad = true;
    messages.clear();
    webSocketService = WebSocketService(
        SocketEndpoints.taskChat.replaceFirst('{task_id}', taskId ?? ''));
    try {
      await getMessageFromLocaldb(firstCall: true);
      connectionLoading.value = false;
      webSocketService.connect(
          headers: {'Authorization': 'Bearer $accessToken'},
          listener: (message) async {
            // Decode the message from JSON
            final decodedMessage =
                jsonDecode(message as String) as Map<String, dynamic>;

            bool doAnimate = true;
            // WebSocket connection established successfully
            if (decodedMessage['type'] == 'connection_success') {
              connectionLoading.value = false;
              connected.value = true;
            }
            // if there is nothing to load more then stop loading
            else if (loadMoreLoading.value &&
                decodedMessage['is_last_batch'] != null) {
              loadMoreLoading.value = false;
            }
            // create model and add to list according to the position
            doAnimate = await _addMessageToListByCheckingType(
                decodedMessage: decodedMessage,
                uid: _uid,
                doAnimate: doAnimate);
            update(['chat']);

            /// animate the scroll controller if necessary
            /// [doAnimate] can be used for detect new message
            if (decodedMessage['is_load_more'] != true && doAnimate) {
              Timer(
                const Duration(milliseconds: 200),
                () {
                  // chatScrollController.animateTo(
                  //   firstLoad
                  //       ? chatScrollController.position.minScrollExtent
                  //       : chatScrollController.position.pixels -
                  //           (decodedMessage['message_type'] == 'text'
                  //               ? 100
                  //               : 500),
                  //   duration: const Duration(milliseconds: 300),
                  //   curve: Curves.easeIn,
                  // );
                },
              );
            }
          },
          onErrors: (error) {
            _error = 'Connection error: $error';
            connectionLoading.value = false;
            connected.value = false;
            errorMessageLoadedLoading.value = true;
          },
          onDones: () {
            if (webSocketService.channel?.closeCode != null) {
              _error =
                  'Connection closed with code: ${webSocketService.channel?.closeCode}';
            }
          });
    } catch (e) {
      _error = 'Failed to connect: $e';
      connectionLoading.value = false;
      connected.value = false;
      errorMessageLoadedLoading.value = true;
      webSocketService.disconnect();
    }
  }

  /// generate an unique id for message to store locally
  String getUniqueId() => const Uuid().v4();

  /// create the [Message] model for add to [messages] to show it in the ui
  Future<bool> _addMessageToListByCheckingType(
      {required Map<String, dynamic> decodedMessage,
      required String uid,
      required bool doAnimate,
      bool fromSend = false}) async {
    /// is the arrived json is a message or operation
    bool isMessage = false;
    List<AssignedToDetail>? mentions;
    String? messageWithMention;
    List<List<int>> mentionIndexes = [];
    // if mentions are availale convert all the mentions and create mention list
    if (decodedMessage['message'] != null) {
      messageWithMention = decodedMessage['message'] as String?;
      decodedMessage['message_with_mention'] = messageWithMention;
      mentions = ((decodedMessage['mentions'] as List<dynamic>?) ?? [])
          .map((e) => AssignedToDetail.fromJson(e as Map<String, dynamic>))
          .toList();
      decodedMessage['message'] = convertMentionsToNames(
          (decodedMessage['message'] as String?) ?? '',
          mentions,
          mentionIndexes);
      print('mention index -> $mentionIndexes');
    }
    switch (decodedMessage['message_type']) {
      case 'text':
        isMessage = true;
        noMessage.value = false;
        final m = TextMessage.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            textMessage: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: 'text',
            taskId: chatTaskId,
            isLoadMore: false,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            mentions: mentions,
            mentionIndexes: mentionIndexes,
            isEdited: (decodedMessage['is_edited'] as bool?) ?? false,
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.textMessage?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.textMessage?.localId == m.localId) ||
              ((element.textMessage?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.textMessage?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        }
        // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'file':
        isMessage = true;
        noMessage.value = false;
        final m = FileMessage.fromJson(decodedMessage, uid: uid);
        // if (!fromSend) {
        //   String? filePath = await pathProvider.downloadSaveToFileAndReturnPath(
        //       path: 'chat/file', module: Module.task, urlPath: m.file ?? '');
        //   print('file location  -> $filePath');
        //   m.filePath = filePath;
        // }

        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            file: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: 'file',
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            mentions: mentions,
            mentionIndexes: mentionIndexes,
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.file?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.file?.localId == m.localId) ||
              ((element.file?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.file?.messageId == m.messageId)));
          if (index != -1) {
            mess.file?.filePath = messages[index].file?.filePath;
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'poll':
        isMessage = true;
        noMessage.value = false;
        final m = Poll.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            poll: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.poll?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.poll?.localId == m.localId) ||
              ((element.poll?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.poll?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'time_expense':
        isMessage = true;
        noMessage.value = false;
        Get.find<CreateTaskController>().updateTaskDetailRealTime();
        final m = TimeExpense.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            timeExpence: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.timeExpence?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.timeExpence?.localId == m.localId) ||
              ((element.timeExpence?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.timeExpence?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          } // if any message got seleted need to avoid a duplication
          final selectedIndex =
              selectedMessages.indexWhere((e) => e.localId == mess.localId);
          if (selectedIndex != -1) {
            selectedMessages[selectedIndex] = mess;
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'location':
        isMessage = true;
        noMessage.value = false;
        final m = CurrentLocationMessage.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            currentLocation: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.currentLocation?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.currentLocation?.localId == m.localId) ||
              ((element.currentLocation?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.currentLocation?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'voice':
        isMessage = true;
        noMessage.value = false;
        final m = VoiceMessage.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            voiceMessage: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.voiceMessage?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.voiceMessage?.localId == m.localId) ||
              ((element.voiceMessage?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.voiceMessage?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'delete_file':
        if (!((decodedMessage['message_exist'] as bool?) ?? true)) {
          noMessage.value = true;
        }
        for (var id in (decodedMessage['message_ids'] as List?) ?? <String>[]) {
          final index =
              messages.indexWhere((m) => m.messageId == (id as String?));
          if (index != -1) {
            messages[index].deleted = true;
            doAnimate = false;
            update([messages[index].localId ?? ""]);
            await taskChatLocalService.insertOrUpdateMessage(
                message: messages[index]);
          }
          // if any message got seleted need to avoid a duplication
          selectedMessages
              .removeWhere((e) => e.localId == messages[index].localId);
        }
        break;

      case 'delete_time_expense':
        if (!((decodedMessage['message_exist'] as bool?) ?? true)) {
          noMessage.value = true;
        }
        for (var id in (decodedMessage['message_ids'] as List?) ?? <String>[]) {
          final index =
              messages.indexWhere((m) => m.messageId == (id as String?));
          if (index != -1) {
            messages[index].deleted = true;
            doAnimate = false;
            update([messages[index].localId ?? ""]);
            await taskChatLocalService.insertOrUpdateMessage(
                message: messages[index]);
          }
          // if any message got seleted need to avoid a duplication
          selectedMessages
              .removeWhere((e) => e.localId == messages[index].localId);
        }

      case 'delete_message':
        Get.find<CreateTaskController>().updateTaskDetailRealTime();
        if (!((decodedMessage['message_exist'] as bool?) ?? true)) {
          noMessage.value = true;
        }
        for (var id in (decodedMessage['message_ids'] as List?) ?? <String>[]) {
          final index =
              messages.indexWhere((m) => m.messageId == (id as String?));
          if (index != -1) {
            messages[index].deleted = true;
            doAnimate = false;
            update([messages[index].localId ?? ""]);
            await taskChatLocalService.insertOrUpdateMessage(
                message: messages[index]);
          }
          // if any message got seleted need to avoid a duplication
          selectedMessages
              .removeWhere((e) => e.localId == messages[index].localId);
        }
        setDateRangeSetter();
        break;

      case 'reaction_update':
        final index = messages.indexWhere(
            (m) => m.messageId == (decodedMessage['message_id'] as String?));
        if (index != -1) {
          doAnimate = false;
          messages[index].reactions =
              (decodedMessage['reactions'] as List<dynamic>?)
                  ?.map((e) => Reactions.fromJson(e, uid))
                  .toList();
          update([messages[index].localId ?? '']);
          update([messages[index].localId ?? ""]);
          await taskChatLocalService.insertOrUpdateMessage(
              message: messages[index]);
        }
        break;

      case 'message_read_by_all':
        final index = messages.indexWhere(
            (m) => m.messageId == (decodedMessage['message_id'] as String?));
        if (index != -1) {
          doAnimate = false;
          Message message = messages[index];
          if (message.textMessage != null) {
            message.textMessage?.readByAll = true;
          } else if (message.currentLocation != null) {
            message.currentLocation?.readByAll = true;
          } else if (message.poll != null) {
            message.poll?.readByAll = true;
          } else if (message.file != null) {
            message.file?.readByAll = true;
          } else if (message.timeExpence != null) {
            message.timeExpence?.readByAll = true;
          } else if (message.voiceMessage != null) {
            message.voiceMessage?.readByAll = true;
          }
          update([messages[index].localId ?? '']);
          update(['chat']);
          await taskChatLocalService.insertOrUpdateMessage(
              message: messages[index]);
        }
        break;

      case 'user_joined':
        messageLoadedLoading.value = false;
        List<AssignedToDetail> temp = [];

        List<String> onlineUsers =
            (decodedMessage['online_users'] as List<dynamic>?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [];
        for (String id in onlineUsers) {
          var onlineUsersId = Get.find<CreateTaskController>()
                  .singleTask
                  .value
                  .assignedToDetails
                  ?.where((e) => e.userId == id)
                  .toList() ??
              [];
          var online = onlineUsersId.isEmpty ? null : onlineUsersId.first;
          if ((decodedMessage['user_id'] as String?) == id && online != null) {
            joinedUser?.value =
                online.copyWith(name: id == _uid ? 'You' : online.name);
            joinedAndLeftebouncer.run(
              () {
                joinedUser?.value = AssignedToDetail();
                update(['user_joined']);
              },
            );
          }
          if (online != null) {
            temp.add(online);
          }
        }
        chatOnlineUsers.value = temp;
        update(['user_joined']);

        break;

      case 'user_left':
        List<AssignedToDetail> temp = [];
        final taskConroller = Get.find<CreateTaskController>();

        List<String> onlineUsers =
            (decodedMessage['online_users'] as List<dynamic>?)
                    ?.map((e) => e.toString())
                    .toList() ??
                [];
        for (String id in onlineUsers) {
          var onlineUsersId = taskConroller.singleTask.value.assignedToDetails
                  ?.where((e) => e.userId == id)
                  .toList() ??
              [];
          var online = onlineUsersId.isEmpty ? null : onlineUsersId.first;

          if (online != null) {
            temp.add(online);
          }
        }
        final user = taskConroller.singleTask.value.assignedToDetails
            ?.where(
              (element) =>
                  element.userId == (decodedMessage['user_id'] as String?),
            )
            .toList();
        leftUser?.value =
            (user?.isEmpty ?? true) ? AssignedToDetail() : user!.first;
        joinedAndLeftebouncer.run(
          () {
            leftUser?.value = AssignedToDetail();
            update(['user_joined']);
          },
        );
        chatOnlineUsers.value = temp;
        update(['user_joined']);
        break;

      case 'user_typing':
        String otherUserId = (decodedMessage['user_id'] as String?) ?? '';
        if (otherUserId != _uid) {
          var otheruserData = Get.find<CreateTaskController>()
              .singleTask
              .value
              .assignedToDetails
              ?.firstWhere((ids) => ids.userId == otherUserId);
          if (otheruserData != null) {
            userRecording?.value = AssignedToDetail();
            userTyping?.value = otheruserData;
            debouncer.run(() {
              userTyping?.value = AssignedToDetail();
            });
          }
        }
        break;

      case 'user_recording':
        String otherUserId = (decodedMessage['user_id'] as String?) ?? '';
        if (otherUserId != _uid) {
          var otheruserData = Get.find<CreateTaskController>()
              .singleTask
              .value
              .assignedToDetails
              ?.firstWhere((ids) => ids.userId == otherUserId);
          if (otheruserData != null) {
            userTyping?.value = AssignedToDetail();
            userRecording?.value = otheruserData;
            debouncer.run(() {
              userRecording?.value = AssignedToDetail();
            });
          }
        }
        break;

      case 'no_messages':
        noMessage.value = true;
        break;

      case 'deleted_messages':
        List<String> deletedIds =
            (decodedMessage['message_ids'] as List<dynamic>?)
                    ?.map((e) => e as String)
                    .toList() ??
                [];
        for (String id in deletedIds) {
          final index = messages.indexWhere((m) => m.messageId == id);
          if (index != -1) {
            messages[index].deleted = true;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          }
          await taskChatLocalService.deleteMessage(messageId: id);
        }
        break;

      case 'add_next_action_date':
        if (decodedMessage['added_next_action_date'] == null) break;
        isMessage = true;
        noMessage.value = false;
        final m = NextActionDate.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            nextActionDate: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (mess.nextActionDate == null) break;
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              ((element.nextActionDate?.localId?.isNotEmpty ?? false) &&
                  (m.localId?.isNotEmpty ?? false) &&
                  element.nextActionDate?.localId == m.localId) ||
              ((element.nextActionDate?.messageId?.isNotEmpty ?? false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.nextActionDate?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
          Get.find<CreateTaskController>().updateTaskDetailRealTime();
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.localId == mess.localId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        // await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      case 'subtask_completion':
        if (decodedMessage['subtask_completion_info'] == null) break;
        isMessage = true;
        noMessage.value = false;
        final m = SubtaskCompletionInfo.fromJson(decodedMessage, uid: uid);
        final mess = Message(
            localId: decodedMessage['local_id'] as String?,
            deleted: (decodedMessage['deleted'] as bool?) ?? false,
            subtaskCompletionInfo: m,
            sender: m.sender,
            messageId: decodedMessage['message_id'] as String?,
            messageType: m.messageType,
            taskId: chatTaskId,
            reactions: (decodedMessage['reactions'] as List<dynamic>?)
                ?.map((e) => Reactions.fromJson(e, uid))
                .toList(),
            timestamp: m.timestamp);
        if (mess.subtaskCompletionInfo == null) break;
        if (fromSend) {
          insertMessageToList(mess);
        } else {
          lastServerMesssage = mess;
          final index = messages.indexWhere((element) =>
              // ((element.subtaskCompletionInfo?.localId?.isNotEmpty ?? false) &&
              //     (m.localId?.isNotEmpty ?? false) &&
              //     element.subtaskCompletionInfo?.localId == m.localId) ||
              ((element.subtaskCompletionInfo?.messageId?.isNotEmpty ??
                      false) &&
                  (m.messageId?.isNotEmpty ?? false) &&
                  (element.subtaskCompletionInfo?.messageId == m.messageId)));
          if (index != -1) {
            messages[index] = mess;
            doAnimate = false;
            update([messages[index].localId ?? "", 'chat']);
          } else {
            if (m.isLoadMore) {
              loadMoreLoading.value = false;
              doAnimate = false;
            }
            insertMessageToList(mess);
          }
          markMessageAsRead(messageId: m.messageId ?? '');
        } // if any message got seleted need to avoid a duplication
        final selectedIndex =
            selectedMessages.indexWhere((e) => e.messageId == mess.messageId);
        if (selectedIndex != -1) {
          selectedMessages[selectedIndex] = mess;
        }
        // await taskChatLocalService.insertOrUpdateMessage(message: mess);
        break;

      default:
        // Handle unsupported message types if needed
        log('message type not found ${decodedMessage['message_type'] as String?}');
        break;
    }
    if (isMessage) {
      if (deletedFromDate.isEmpty) {
        deletedFromDate = DateTimeFormater.getDateByDayMonthYear(
            (decodedMessage['timestamp'] as String?) ?? '');
      }
      if (deletedFromDate.isNotEmpty) {
        deletedToDate = DateTimeFormater.getDateByDayMonthYear(
            (decodedMessage['timestamp'] as String?) ?? '');
      }
      deleteCallDebouncer.run(
        () {
          getDeletedMessages();
        },
      );
    }
    return doAnimate;
  }

  /// close channel connection
  void closeConnetion(BuildContext context) {
    // if (!connected.value) {
    //   GoRouter.of(context).pop();
    //   return;
    // }
    try {
      messages.clear();
      // channel.sink.close();
      webSocketService.disconnect();
      connected.value = false;
      log('connection closed');
      if (isRecording.value) {
        stopRecording();
      }

      // channel.sink.close(status.goingAway);
      // GoRouter.of(context).pop();
    } catch (e) {
      log('Channel close error =>$e');
    }
  }

  /// responsible for adding message to the channel
  void addMessageToChannel(
      {required Map<String, dynamic> data,
      Map<String, dynamic>? message}) async {
    try {
      print('send message ==> $data');
      if (message != null) {
        noMessage.value = false;
        await _addMessageToListByCheckingType(
          decodedMessage: message,
          uid: _uid,
          doAnimate: false,
          fromSend: true,
        );
        data['local_id'] = message['local_id'];
      }
      webSocketService.sendMessage(jsonEncode(data));
    } catch (e) {
      log('message sending error $e');
      rethrow;
    }
  }

  /// add message to the list [messages] by binary search with datetime
  void insertMessageToList(Message m) {
    int left = 0;
    int right = messages.length - 1;
    final newMessageTime = DateTime.tryParse(m.timestamp ?? '');
    // using binary search to find the position of message in chat
    while (left <= right) {
      int mid = left + (right - left) ~/ 2;
      if (DateTime.tryParse(messages[mid].timestamp ?? '')!
          .isAfter(newMessageTime!)) {
        left = mid + 1;
      } else {
        right = mid - 1;
      }
    }
    messages.insert(left, m);
    setDateRangeSetter();
    update(['chat']);
  }

  /// set the date top indicator for chat messages
  /// create a map [dateRangeSetter] with date and message local id
  void setDateRangeSetter() {
    try {
      dateRangeSetter.clear();
      for (var m in messages) {
        if (m.deleted) continue;
        final newMessageTime = DateTime.tryParse(m.timestamp ?? '');
        if (newMessageTime != null) {
          final date =
              DateTimeFormater.getDateByDayMonthYear(m.timestamp ?? '');
          DateTopMessage dateTopper =
              DateTopMessage(id: m.localId ?? '', time: newMessageTime);

          if (dateRangeSetter.containsKey(date)) {
            if ((dateRangeSetter[date]?.time.isAfter(dateTopper.time) ??
                false)) {
              dateRangeSetter[date] = dateTopper;
            } else {
              log('not there-> date not before');
            }
          } else {
            dateRangeSetter[date] = dateTopper;
          }
        }
      }
      // update(['chat']);
    } catch (e) {
      log('setDateRangeSetter => $e');
    }
  }

  /// get deleted messages id
  void getDeletedMessages() {
    if (messages.isEmpty) return;
    addMessageToChannel(data: {
      "message_type": "get_deleted_messages",
      "from_date": deletedFromDate,
      "to_date": deletedToDate
    });
    deletedFromDate = deletedToDate;
    deletedToDate = '';
  }

  /// get messages form local db according to the current massage list limit
  Future<void> getMessageFromLocaldb({required bool firstCall}) async {
    try {
      log('getMessageFromLocaldb called');
      final messageList = await taskChatLocalService.getMessagesWithLimit(
          limit: firstCall ? 40 : 20,
          offset: firstCall ? 0 : messages.length,
          taskId: chatTaskId);
      log('getMessageFromLocaldb message list => ${messageList?.length}');
      for (var e in messageList ?? <Message>[]) {
        final index = messages.indexWhere((element) =>
            ((element.localId?.isNotEmpty ?? false) &&
                (e.localId?.isNotEmpty ?? false) &&
                element.localId == e.localId) ||
            ((e.messageId?.isNotEmpty ?? false) &&
                (element.messageId?.isNotEmpty ?? false) &&
                e.messageId == element.messageId));
        if (index == -1 || index == null) {
          insertMessageToList(e);
        }
      }
      loadMoreLoading.value = false;
    } catch (e) {
      log('getMessageFromLocaldb exception => ${e.toString()}');
    }
  }

  /// get time string by substract 5 hr 30 min for local use
  String _getTimeString() => DateTime.now()
      .add(const Duration(hours: -5, minutes: -30))
      .toIso8601String();

  /// mark message as read
  void markMessageAsRead({required String messageId}) {
    addMessageToChannel(
        data: {"message_type": "message_read", "message_id": messageId});
  }

  /// check while user intraction to textfield to  find the mentions
  void checkForMentions(String value) {
    cursorPosition = controller.selection.baseOffset;

    if (cursorPosition == -1 || value.isEmpty) {
      showMentionList.value = [];
      return;
    }

    // Handle mention removal
    if (lastTypedText.length > value.length) {
      _handleMentionDeletion(value);
    }

    String textBeforeCursor = value.substring(0, cursorPosition);
    int atIndex = textBeforeCursor.lastIndexOf('@');

    // Validate @ symbol position
    bool isValidMentionStart = atIndex != -1 &&
        (atIndex == 0 || !_isAlphanumeric(textBeforeCursor[atIndex - 1]));

    if (isValidMentionStart) {
      lastAtIndex = atIndex;
      _updateMentionSuggestions(textBeforeCursor.substring(atIndex + 1));
    } else {
      _clearMentionState();
    }

    lastTypedText = value;
  }

  /// mark the mention by user selection
  void markMention(AssignedToDetail user) {
    if (lastAtIndex == null) return;

    String currentText = controller.text;
    String beforeMention = currentText.substring(0, lastAtIndex!);
    String afterMention = currentText.substring(cursorPosition);
    String mentionText = '@${user.name}';

    // Update text and cursor position
    String newText = '$beforeMention$mentionText $afterMention';
    controller.text = newText;

    // Generate unique identifier for this mention instance
    String mentionId = '${user.id}_${DateTime.now().microsecondsSinceEpoch}';

    // Track mention data with unique identifier
    mentionTracker.add(MentionData(
        id: mentionId,
        start: lastAtIndex!,
        end: lastAtIndex! + mentionText.length,
        user: user));

    // Sort mentionTracker by position for proper tracking
    mentionTracker.sort((a, b) => a.start.compareTo(b.start));

    // Update cursor position and clear suggestion list
    controller.selection = TextSelection.collapsed(
      offset: beforeMention.length + mentionText.length + 1,
    );
    showMentionList.value = [];
  }

  /// while user cler the text that contains mention delete the data form the mention list also
  void _handleMentionDeletion(String newValue) {
    // Create a list of mentions to remove
    List<MentionData> mentionsToRemove = [];

    for (var mention in mentionTracker) {
      if (_isMentionDeleted(mention, newValue)) {
        mentionsToRemove.add(mention);
      } else {
        // Update positions for remaining mentions if they come after deleted text
        int lengthDifference = lastTypedText.length - newValue.length;
        if (mention.start > cursorPosition) {
          mention.start -= lengthDifference;
          mention.end -= lengthDifference;
        }
      }
    }

    // Remove the identified mentions
    mentionTracker.removeWhere((mention) => mentionsToRemove.contains(mention));

    // Update positions of all mentions after deletion
    _updateMentionPositions();
  }

  /// update the metions positions in the list to the proper position
  void _updateMentionPositions() {
    // Re-calculate positions of all mentions based on current text
    String text = controller.text;
    for (var mention in mentionTracker) {
      String mentionText = '@${mention.user.name}';
      int searchStart = math.max(0, mention.start - mentionText.length);
      int searchEnd = math.min(text.length, mention.end + mentionText.length);

      String searchSection = text.substring(searchStart, searchEnd);
      int relativePosition = searchSection.indexOf(mentionText);

      if (relativePosition != -1) {
        mention.start = searchStart + relativePosition;
        mention.end = mention.start + mentionText.length;
      }
    }
  }

  /// check wether the given mention data is cleared by the user or not
  bool _isMentionDeleted(MentionData mention, String newText) {
    if (mention.start >= newText.length) return true;
    if (mention.end > newText.length) return true;

    // Check if the specific mention instance was deleted
    String mentionText = '@${mention.user.name}';
    String textAtMention =
        newText.substring(mention.start, math.min(mention.end, newText.length));

    return textAtMention != mentionText;
  }

  /// update the mention suggestions list [showMentionList] using the given query
  void _updateMentionSuggestions(String query) {
    query = query.toLowerCase();
    if (query.isEmpty) {
      showMentionList.value =
          Get.find<CreateTaskController>().singleTask.value.assignedToDetails ??
              [];
    } else {
      showMentionList.value = (Get.find<CreateTaskController>()
                  .singleTask
                  .value
                  .assignedToDetails ??
              [])
          .where((user) => (user.name ?? '').toLowerCase().contains(query))
          .toList();
    }
  }

  /// clear the menstions
  void _clearMentionState() {
    lastAtIndex = null;
    showMentionList.value = [];
  }

  /// check wether the char send is a alfabet or numeric value
  bool _isAlphanumeric(String char) {
    return RegExp(r'[a-zA-Z0-9]').hasMatch(char);
  }

  // Get list of mentioned users in order of appearance
  List<AssignedToDetail> getMentionedUsers() {
    return mentionTracker.map((mention) => mention.user).toList();
  }

  /// get formatted message, will retrun the message by replacing the @mention names with the @userId
  /// also add the userId to the [mentionedUserIds] for message sending
  String getFormattedMessage() {
    String message = controller.text.trim();

    // Sort mentions in reverse order to process from end to start
    // This prevents position shifts while replacing
    List<MentionData> sortedMentions = [...mentionTracker];
    sortedMentions.sort((a, b) => b.start.compareTo(a.start));

    // Replace each @name with @id
    for (var mention in sortedMentions) {
      String nameText = '@${mention.user.name}';
      String idText = '@${mention.user.id}';
      // add user id to send to server
      mentionedUserIds.add(mention.user.id ?? '');

      // Only replace if the mention still exists at the expected position
      if (mention.start < message.length &&
          mention.end <= message.length &&
          message.substring(mention.start, mention.end) == nameText) {
        message = message.replaceRange(mention.start, mention.end, idText);
      }
    }

    return message;
  }

  /// Optional: Method to convert message back from IDs to names for display
  String convertIdsToNames(String message) {
    // Get all participants for ID lookup
    final participants = Get.find<CreateTaskController>().participants;

    // Create a map of id to name for quick lookup
    final idToName = {
      for (var user in participants) '@${user.id}': '@${user.name}'
    };

    // Replace all @id with @name
    idToName.forEach((id, name) {
      message = message.replaceAll(id, name);
    });

    return message;
  }

  /// Convert the mentions in message to Names to display to user
  /// Also track the start and end indices of each mention in the transformed text
  String convertMentionsToNames(String message,
      List<AssignedToDetail>? mentions, List<List<int>> mentionIndexes) {
    if (mentions == null || mentions.isEmpty) {
      return message;
    }

    String displayMessage = message;
    // Create a map for quick user lookup
    final userMap = {for (var user in mentions) user.id ?? '': user.name ?? ''};

    // We'll process matches one by one to track position shifts
    RegExp mentionRegex = RegExp(r'@([a-zA-Z0-9]+)');

    // Clear existing indices since we'll recalculate them
    mentionIndexes.clear();

    // Track offset changes as we replace text
    int offset = 0;

    // Find all matches first so we can process them in order
    final matches = mentionRegex.allMatches(message).toList();

    for (final match in matches) {
      final userId = match.group(1) ?? '';
      final originalText = match.group(0) ?? ''; // The full @userId

      if (userMap.containsKey(userId)) {
        final userName = userMap[userId] ?? '';
        final replacementText = '@$userName';

        // Calculate the current position with offset adjustment
        final startIndex = match.start + offset;

        // Replace just this occurrence at the calculated position
        final beforeReplacement = displayMessage.substring(0, startIndex);
        final afterReplacement =
            displayMessage.substring(startIndex + originalText.length);
        displayMessage = beforeReplacement + replacementText + afterReplacement;

        // Calculate end index
        final endIndex = startIndex + replacementText.length;

        // Add to our tracking list
        mentionIndexes.add([startIndex, endIndex]);

        // Update offset for future replacements
        offset += (replacementText.length - originalText.length);
      }
    }

    return displayMessage;
  }

  /// clear mentions
  void clearMentionsAfterEdit() {
    controller.text = '';
    editingMessage = null;
    mentionedUserIds.clear();
    showMentionList.clear();
    mentionTracker.clear();
    mentionsMap.clear();
    clearSelectedMessages();
  }

  /// Initialize mentions and text field when starting to edit a message
  void initializeMessageEdit() {
    /// first message in selected message will be the one to edit
    Message message = selectedMessages.first;
    editingMessage = message;
    // Clear any existing state
    mentionTracker.clear();
    mentionedUserIds.clear();

    // Set the message text in the controller
    controller.text = message.textMessage?.message ?? '';

    // If the message has mentions, reconstruct the mention tracking
    if (message.mentions?.isNotEmpty ?? false) {
      final participants = Get.find<CreateTaskController>().participants;
      final userMap = {for (var user in participants) user.id: user};

      // Find all @mentions in the text
      RegExp mentionRegex = RegExp(r'@([a-zA-Z0-9]+)');
      final matches = mentionRegex
          .allMatches(message.textMessage?.messageWithMention ?? '');

      for (var match in matches) {
        final userId = match.group(1);
        if (userId != null && userMap.containsKey(userId)) {
          final user = userMap[userId]!;
          final mentionId =
              '${user.id}_${DateTime.now().microsecondsSinceEpoch}';

          mentionTracker.add(MentionData(
            id: mentionId,
            start: match.start,
            end: match.end,
            user: user,
          ));
        }
      }

      // Convert IDs to names in the display text
      final displayText = convertMentionsToNames(
          message.textMessage?.message ?? '', message.mentions, []);
      controller.text = displayText;

      // Update cursor position to end of text
      controller.selection = TextSelection.collapsed(
        offset: controller.text.length,
      );
    }
  }

  /// message typing..
  void messageTyping() {
    addMessageToChannel(
        data: {"message_type": "message_typing", "is_typing": true});
  }

  /// message recording
  void messageRecording() {
    addMessageToChannel(
        data: {"message_type": "message_recording", "is_recording": true});
  }

  /// send text message
  void sendTextMessage() async {
    String text = getFormattedMessage();
    if (text.isNotEmpty) {
      try {
        String localId = getUniqueId();
        // create a model for showing it to the ui before sending it to server
        // message.
        var textMessage = TextMessage(
          currentUid: _uid,
          isLoadMore: false,
          localId: localId,
          message: controller.text.trim(),
          messageType: 'text',
          readByAll: false,
          sender: true,
          userId: _uid,
          readBy: [],
          timestamp: _getTimeString(),
        );
        addMessageToChannel(data: {
          "message_type": "text", "message": text,
          // list of mensions, [userid] to show the mensions
          "mentions": mentionedUserIds.map((e) => e.toString()).toList(),
          // // add message id in replied to for send message as a replay to another message
          // "replied_to": "message id"
        }, message: textMessage.toJson());
        controller.clear();
        mentionedUserIds.value = [];
        firstLoad = false;
      } catch (e) {
        log('Failed to send message: $e');
        _error = 'Failed to send message: $e';
      }
    }
  }

  /// edit text message
  /// Edit and send a text message with mentions
  void editTextMessage() async {
    String text = getFormattedMessage();
    try {
      // Update the message's text content
      editingMessage?.textMessage?.message = text;

      Map<String, dynamic> map = {
        "message_type": "edit_message",
        "message": text,
        "message_id": editingMessage?.messageId,
      };

      // Handle mentions
      if (mentionedUserIds.isNotEmpty) {
        // Add new mentions
        map['mentions'] = [
          ...mentionedUserIds.map((e) => e.toString()).toList(),
          ...(editingMessage?.mentions?.map((e) => e.id).toList() ?? [])
        ];
      }

      addMessageToChannel(data: map);

      // Clear state after successful edit
      controller.clear();
      mentionedUserIds.clear();
      mentionTracker.clear();
      editingMessage = null;
      firstLoad = false;
      clearSelectedMessages();
    } catch (e) {
      log('Failed to edit message: $e');
      _error = 'Failed to edit message: $e';
      // You might want to show this error to the user
    }
  }

  /// add next action date
  Future<void> addNextActionDateMessage(
      {required NextActionDate nextActionDate}) async {
    nextActionDate.byWhom = await SecureStorage.getUserId();
    nextActionDate.localId = getUniqueId();
    addMessageToChannel(data: {
      "message_type": "add_next_action_date",
      "added_next_action_date": nextActionDate.toJson(),
      "local_id": nextActionDate.localId
    });
  }

  /// create poll voting
  void createPollVoting({required CreatePoll createPoll}) {
    try {
      String localId = getUniqueId();
      // create a model for showing it to the ui before sending it to server
      var poll = Poll(
        activeUntil: createPoll.activeUntil,
        anonymousVote: createPoll.isAnonymousVotingAllowed,
        currentUid: _uid,
        isLoadMore: false,
        localId: localId,
        messageType: 'poll',
        multipleAnswer: createPoll.isMultipleSelectionAllowed,
        readBy: [],
        readByAll: false,
        sender: true,
        userId: _uid,
        pollQuestion: createPoll.question,
        timestamp: _getTimeString(),
        resonRequired: createPoll.isReasonRequired,
        pollAnswers: List.generate(
            createPoll.answers?.length ?? 0, (index) => PollAnswer()),
      );
      createPoll.localId = localId;
      addMessageToChannel(data: createPoll.toJson());
      controller.clear();
      firstLoad = false;
    } catch (e) {
      log('Failed to create poll: $e');
      _error = 'Failed to create poll: $e';
    }
  }

  /// add vote for pole
  void addVoteforPol({required VotePoll votePoll}) {
    try {
      addMessageToChannel(data: votePoll.toJson());
      controller.clear();
      firstLoad = false;
    } catch (e) {
      log('Failed to create poll: $e');
      _error = 'Failed to create poll: $e';
    }
  }

  /// check for load more
  void checkLoading() async {
    if (chatScrollController.offset ==
        chatScrollController.position.maxScrollExtent) {
      loadMoreLoading.value = true;
      await getMessageFromLocaldb(firstCall: false);
      update(['chat']);
      addMessageToChannel(data: {
        "message_type": "load_more",
        "last_message_id":
            lastServerMesssage?.messageId ?? messages.last.messageId
      });
    }
  }

  /// create time and expence chat
  void addTimeExpence({required TimeExpenseUpdation timeExpenceUpdation}) {
    try {
      String localId = getUniqueId();
      // create a model for showing it to the ui before sending it to server
      var timeExpence = TimeExpense(
          isLoadMore: false,
          localId: localId,
          sender: true,
          userId: _uid,
          readByAll: false,
          messageType: 'time_expense',
          timestamp: _getTimeString(),
          timeExpenseData: TimeExpenseData(
            description: timeExpenceUpdation.description,
            time: timeExpenceUpdation.time,
            expense: timeExpenceUpdation.expense,
            userId: _uid,
          ));
      addMessageToChannel(
        data: timeExpenceUpdation.toJson(),
        message: timeExpence.toJson(),
      );
    } catch (e) {
      log('Failed to update time and expence: $e');
      _error = 'Failed to update time and expence: $e';
    }
  }

  /// getImage from Storage
  void getImageBase64({required bool camera}) async {
    try {
      final images = await ImagePickerClass.getImage(camera: camera);
      if (images != null && images.base64 != null) {
        loadedImages.value = [images]; // Assign the image to loadedImages
      }
    } catch (e) {
      log('Failed to get image: $e');
      _error = 'Failed to get image: $e';
      return;
    }
  }

  /// send image base64
  void sendImageBase64() async {
    try {
      if (loadedImages.isEmpty) return;
      String localId = getUniqueId();
      String? filePath = await pathProvider.copyFileToPath(
          path: '$chatTaskId/chat/file',
          file: loadedImages[0].fileImage!,
          module: Module.task);

      String text = getFormattedMessage();

      // create a model for showing it to the ui before sending it to server
      var file = FileMessage(
        localId: localId,
        currentUid: _uid,
        file: loadedImages[0].base64 ?? '',
        fileType: 'image',
        timestamp: _getTimeString(),
        isLoadMore: false,
        messageType: 'file',
        readByAll: false,
        sender: true,
        message: controller.text.trim(),
        userId: _uid,
        filePath: filePath,
      );
      final data = {
        "message_type": "file",
        "files": List.generate(
          loadedImages.length,
          (index) => {
            "file": loadedImages[index].base64 ?? '',
            // "file_type": loadedImages[index].type ?? ''
            "file_type": 'image'
          },
        ),
        "messages": [text],
        "mentions": mentionedUserIds.map((e) => e.toString()).toList(),
      };
      addMessageToChannel(data: data, message: file.toJson());
      controller.clear();
      loadedImages.clear();
    } catch (e) {
      log('Failed to send image: $e');
      _error = 'Failed to send image: $e';
      return;
    }
  }

  /// download file and store it in local db for ofline chat list
  void downloadFile(String? messageId) async {
    if (messageId?.isNotEmpty ?? false) {
      downloadingMessagesFilesId.add(messageId!);
    } else {
      return;
    }
    Message message = messages.firstWhere((m) => m.messageId == messageId);
    String? filePath = await pathProvider.downloadSaveToFileAndReturnPath(
        path: '$chatTaskId/file',
        module: Module.task,
        urlPath: message.file?.file ?? '');
    message.file?.filePath = filePath;
    final index = messages.indexWhere((m) => m.messageId == messageId);
    if (index != -1 && index != null) {
      messages[index] = message;
      update(['chat']);
    }
    downloadingMessagesFilesId.remove(messageId);
    await taskChatLocalService.updateFileMessageDownloadPath(
        fileMessage: message.file!);
  }

  /// clear image form selected list
  void clearImageFromSelectedList(int index) {
    if (loadedImages.isEmpty) return;
    loadedImages.removeAt(index);
  }

  /// send pdf base64
  void sendPdfBase64() async {
    try {
      final pdf = await PdfPickerImpl().getPdf();
      if (pdf == null || pdf.base64 == null) return;
      final base64 = pdf.base64!.split('base64,').last;
      String localId = getUniqueId();
      // create a model for showing it to the ui before sending it to server
      String? filePath = await pathProvider.copyFileToPath(
          path: '$chatTaskId/file', file: pdf.file!, module: Module.task);
      var file = FileMessage(
          currentUid: _uid,
          userId: _uid,
          file: base64,
          fileType: 'pdf',
          messageType: 'file',
          isLoadMore: false,
          sender: true,
          readByAll: false,
          localId: localId,
          timestamp: _getTimeString(),
          filePath: filePath,
          message: filePath?.split('/').last);
      final typee = (file.message ?? '').split('.').last;
      final data = {
        "message_type": "file",
        "files": [
          {"file": base64, "file_type": getTypeOfFile(typee)}
        ],
        "messages": [pdf.name ?? 'Document']
      };
      addMessageToChannel(
        data: data,
        message: file.toJson(),
      );
    } catch (e) {
      return;
    }
  }

  /// return the type of file as ["image"] or ["pdf"] by checking the extension
  String getTypeOfFile(String type) {
    if (type == 'jpg' ||
        type == 'png' ||
        type == 'gif' ||
        type == 'jpeg' ||
        type == 'image') {
      return 'image';
    } else {
      return 'pdf';
    }
  }

  /// delete message
  void deleteMessage() async {
    deleteFileFromChat();
    deleteTimeExpense();
    await deleteNextActionDate();
    deleteOtherMessages();
    for (var mess in selectedMessages) {
      mess.deleted = true;
      await _addMessageToListByCheckingType(
          decodedMessage: mess.toJson(),
          uid: await SecureStorage.getUserId() ?? '',
          doAnimate: false,
          fromSend: true);
    }
    setDateRangeSetter();
    clearSelectedMessages();
  }

  /// delete next action date
  deleteNextActionDate() async {
    final nextActionDates = selectedMessages
        .where((e) => e.messageType == 'add_next_action_date')
        .toList();
    if (nextActionDates.isEmpty) {
      return;
    }
    final userid = await SecureStorage.getUserId();
    for (var nextActionDate in nextActionDates) {
      addMessageToChannel(data: {
        "message_type": "remove_next_action_date",
        "message_id": nextActionDate.messageId,
        "removed_next_action_date": {
          "local_id": nextActionDate.nextActionDate?.localId,
          "date": nextActionDate.nextActionDate?.date,
          "description": nextActionDate.nextActionDate?.description,
          "by_whom": userid,
        }
      });
    }
    Get.find<CreateTaskController>().updateTaskDetailRealTime();
  }

  /// delete other messages
  void deleteOtherMessages() async {
    final deleteMessage = selectedMessages
        .where((e) => (e.messageType != 'time_expense' &&
            e.messageType != 'file' &&
            e.messageType != 'add_next_action_date'))
        .toList();
    if (deleteMessage.isEmpty) {
      return;
    }
    addMessageToChannel(data: {
      "message_type": "delete_message",
      "message_ids": deleteMessage.map((e) => e.messageId).toList()
    });
  }

  /// delete time expense
  void deleteTimeExpense() {
    final timeExpense =
        selectedMessages.where((e) => e.messageType == 'time_expense').toList();
    if (timeExpense.isEmpty) {
      return;
    }
    addMessageToChannel(data: {
      "message_type": "delete_time_expanse",
      "messages": List.generate(
        timeExpense.length,
        (index) {
          final data = timeExpense[index].timeExpence;
          return {
            "time_expense_id": data?.timeExpenseId ?? '',
            "time_expense_entry_id": data?.timeExpenseEntryId,
            "message_id": data?.messageId
          };
        },
      )
    });
  }

  /// delete file from chat
  void deleteFileFromChat() async {
    final fileToDelete =
        selectedMessages.where((e) => e.messageType == 'file').toList();
    if (fileToDelete.isEmpty) {
      return;
    }
    addMessageToChannel(data: {
      "message_type": "delete_file",
      "message_ids": List.generate(
          fileToDelete.length, (index) => fileToDelete[index].messageId),
      "files": List.generate(
          fileToDelete.length, (index) => fileToDelete[index].file!.file)
    });
  }

  void selectOrUnselectMessage({required Message message}) {
    if (selectedMessages.isEmpty) {
      selectedMessages.add(message);
      update(['chat']);
      return;
    } else {
      selectedMessages.clear();
      update(['chat']);
      return;
    }
    // if (selectedMessages.isEmpty) {
    //   selectedMessages.add(message);
    //   update(['chat']);
    //   return;
    // }
    // if (selectedMessages.length == 1 &&
    //     (selectedMessages.first.sender == false) &&
    //     selectedMessages.first.messageId == message.messageId) {
    //   clearSelectedMessages();
    //   return;
    // }
    // if (!(message.sender ?? true)) {
    //   return;
    // }
    // final index =
    //     selectedMessages.indexWhere((m) => m.messageId == message.messageId);
    // if (index == -1) {
    //   selectedMessages.removeWhere((e) => e.sender == false);
    //   selectedMessages.add(message);
    // } else {
    //   selectedMessages.removeWhere((m) => m.messageId == message.messageId);
    // }

    // // if (selectedMessages.length >= 2) {
    // //   int nonSenderIndex =
    // //       selectedMessages.indexWhere((e) => e.sender != false);
    // //   if (nonSenderIndex != -1) {
    // //     selectedMessages.removeAt(nonSenderIndex);
    // //   }
    // // }
    update(['chat']);
  }

  void clearSelectedMessages() {
    selectedMessages.value = [];
    update(['chat']);
  }

  /// choose reacion
  void addReaction({required String emoji, required Message message}) async {
    final user = await SecureStorage.getToken();
    List<Reactions> reactions = message.reactions ?? [];
    int index = reactions.indexWhere((e) => e.userId == user.uid);
    if (index != -1) {
      reactions[index] = (Reactions(
          emoji: emoji, name: user.name, userId: user.uid, myReaciton: true));
    } else {
      reactions.add(Reactions(
          emoji: emoji, name: user.name, userId: user.uid, myReaciton: true));
    }
    message.reactions = reactions;
    update([message.localId ?? '']);
    addMessageToChannel(
      data: {
        "message_type": "update_reaction",
        "message_id": message.messageId ?? '',
        "reaction": emoji
      },
      //  message: message.toJson()
    );
    clearSelectedMessages();
  }

  /// remove reations
  void removeReaction({required Message message}) async {
    List<Reactions> reactions = message.reactions ?? [];
    reactions.removeWhere((e) => e.myReaciton);
    message.reactions = reactions;
    update([message.localId ?? '']);
    addMessageToChannel(data: {
      "message_type": "update_reaction",
      "message_id": message.messageId,
      "to_delete": true
    });
  }

  // void getCurrentLocation() async {
  //   currentLocation.value = '';
  //   currentLocationLatLong.value = <double>[];
  //   currentLocationFetching.value = true;
  //   final locationService = LocationService();
  //   final location = await locationService.getLatLong();
  //   if (location == null) {
  //     currentLocationFetching.value = false;
  //     return;
  //   }
  //   currentLocationLatLong.value = location;
  //   log('currentLocation : ===> ${currentLocation.value}');
  //   currentLocation.value =
  //       await locationService.getAddressFromLatLng(location[0], location[1]) ??
  //           '';
  //   currentLocationFetching.value = false;
  // }

  void getCurrentLocation() async {
    currentLocation.value = '';
    currentLocationLatLong.value = <double>[];
    currentLocationFetching.value = true;

    final locationService = LocationService();

    try {
      final location = await locationService.getLatLong();
      if (location == null) {
        log('Failed to fetch location');
        return;
      }

      currentLocationLatLong.value = location;

      log('Fetching address...');
      final address =
          await locationService.getAddressFromLatLng(location[0], location[1]);
      currentLocation.value = address ?? '';
    } catch (e) {
      log('Error fetching location: $e');
    } finally {
      currentLocationFetching.value = false; // Ensure it stops loading
    }
  }

  /// send current location
  void sendCurrentLocation(BuildContext context) {
    try {
      String localId = getUniqueId();
      // create a model for showing it to the ui before sending it to server
      var currentLocation = CurrentLocationMessage(
        currentUid: _uid,
        isLoadMore: false,
        localId: localId,
        location: currentLocationLatLong,
        place: this.currentLocation.value,
        messageType: 'location',
        timestamp: _getTimeString(),
        sender: true,
        userId: _uid,
        readByAll: false,
      );
      addMessageToChannel(
        data: {
          "message_type": "location",
          "location": currentLocationLatLong,
          "place": this.currentLocation.value
        },
        message: currentLocation.toJson(),
      );
      GoRouter.of(context).pop();
    } catch (e) {
      return;
    }
  }

  /// get map for current location
  void launchMapCurrentLocation(BuildContext context, List<double> location) {
    LaunchUrl.launchMapLatLong(location: location, context: context);
  }

  playAudioIdCahnge(String id) {
    playingAuioId.value = id;
    update(['chat']);
  }

  /// on mic tap record and stop
  void micTap() {
    if (isRecording.value) {
      stopRecording();
    } else {
      startRecording();
    }
  }

  /// add counter for timer voice chat
  void startRecordTimer() {
    recordDuration.value = 0;
    recordDurationinMilliSeconds.value = 0;
    messageRecording();
    recordTimer = Timer.periodic(const Duration(milliseconds: 1), (_) {
      recordDurationinMilliSeconds.value++;
      if (recordDurationinMilliSeconds % 300 == 0) {
        messageRecording();
      }
      if ((recordDurationinMilliSeconds.value % 1000) == 0) {
        recordDuration.value++;
      }
    });
  }

  /// end record timer
  void endRecordTimer() {
    recordTimer.cancel();
  }

  /// start recording audio
  void startRecording() async {
    recordDuration.value = 0;
    recordDurationinMilliSeconds.value = 0;
    recordedAudio.value = '';
    isRecording.value = true;
    await soundManager.startRecording();
    startRecordTimer();
  }

  /// stop recording audio
  void stopRecording() async {
    await soundManager.stopRecording();
    endRecordTimer();
    recordedAudio.value = soundManager.getBase64Audio() ?? '';
    isRecording.value = false;
    getRecordDuration();
    audioPlayerHandler = AudioPlayerHandler(base64Audio: recordedAudio.value)
      ..totalDuration =
          Duration(milliseconds: recordDurationinMilliSeconds.value);
    // ..totalDuration = Duration(seconds: recordDuration.value);
  }

  /// play pause controller
  void playPauseRecordedAudio() {
    if (isPaused.value) {
      resumeRecordedAudio();
    } else if (isPlaying.value) {
      pauseRecordedAudio();
      // _stopPlayingRecordedAudio();
    } else {
      playRecordedAudio();
    }
  }

  /// delete recorded audio
  void deleteRecordedAudio() {
    recordedAudio.value = '';
  }

  void getRecordDuration() {
    recordDuration.value = soundManager.getRecordDuration() ~/ 1000;
    recordDurationinMilliSeconds.value = soundManager.getRecordDuration();
  }

  // void getPlaybackPosition() {
  //   playBackPosition.value = soundManager.getPlaybackPosition();
  // }

  /// when recording finished
  void whenFinished() {
    isPlaying.value = false;
    isPaused.value = false;
  }

  /// play recorded audio
  void playRecordedAudio() async {
    isPlaying.value = true;
    isPaused.value = false;
    // final play = await soundManager.playRecording(whenFinished: _whenFinished);
    final play = await audioPlayerHandler.playAudioFromBase64(
        recordedAudio.value,
        audioId: 'recorded_audio_no_id',
        onCurrentPositionChanged: (currentPosition) {},
        whenFinished: whenFinished);
    if (!play) {
      isPlaying.value = false;
      log('-------------------error playing audio------------------');
    }
    // print('player status -> ${soundManager.isPlaying()}');
    // while (soundManager.isPlaying() && isPlaying.value && !isPaused.value) {
    //   print('playing');
    // }
    // isPlaying.value = false;
  }

  /// pause recorded audio
  void pauseRecordedAudio() async {
    // await soundManager.pausePlayback();
    audioPlayerHandler.pauseAudio();
    isPlaying.value = false;
    isPaused.value = true;
  }

  /// pause recorded audio
  void stopPlayingRecordedAudio() async {
    // await soundManager.stopPlayback();
    audioPlayerHandler.stopAudio();
    isPlaying.value = false;
    isPaused.value = false;
  }

  /// resume recorded audio
  void resumeRecordedAudio() async {
    // await soundManager.resumePlayback();
    audioPlayerHandler.resumeAudio(id: 'recorded_audio_no_id');
    isPlaying.value = true;
    isPaused.value = false;
  }

  /// send audio
  void sendAudio() {
    getRecordDuration();
    if (isPlaying.value) stopPlayingRecordedAudio();
    String localId = getUniqueId();
    String duration =
        // DateTimeFormater.getDurtionFromSeconds(recordDuration.value);
        DateTimeFormater.getDurationFromMilliseconds(
            recordDurationinMilliSeconds.value);

    // create a model for showing it to the ui before sending it to server
    var voiceMessage = VoiceMessage(
      currentUid: _uid,
      localId: localId,
      duration: duration,
      isLoadMore: false,
      messageType: 'voice',
      readByAll: false,
      sender: true,
      userId: _uid,
      voice: recordedAudio.value,
      timestamp: _getTimeString(),
    );
    addMessageToChannel(
      data: {
        "message_type": "voice",
        "voice_message": recordedAudio.value,
        "duration": duration
      },
      message: voiceMessage.toJson(),
    );
    recordedAudio.value = '';
  }
}

// Helper class to track mention positions
class MentionData {
  final String id; // Unique identifier for each mention instance
  int start;
  int end;
  final AssignedToDetail user;

  MentionData({
    required this.id,
    required this.start,
    required this.end,
    required this.user,
  });
}
