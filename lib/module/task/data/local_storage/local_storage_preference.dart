import 'dart:developer';

import 'package:bizkit/service/secure_storage/local_storage.dart';

class LocalStoragePreferenceTask {
  // Storage key for task caching preference
  static String taskCachingKey = 'task_caching_enabled';

  static String swipeHintVisibleKey = 'swipe_hint_visible';

  /// Sets whether tasks should be cached locally
  static Future<void> setTaskCachingEnabled(bool enabled) async {
    await LocalStorageService.setBool(taskCachingKey, enabled);
    log('Task caching preference updated: $enabled');
  }

  /// Retrieves whether tasks are set to be cached locally
  /// Returns false if no preference has been set
  static Future<bool> isTaskCachingEnabled() async {
    final isCachingEnabled = await LocalStorageService.getBool(taskCachingKey);
    return isCachingEnabled ?? false;
  }

  /// Updates the counter for the visibility of the swipe hint.
  /// [count] - The number of times the swipe hint has been shown.
  static Future<void> setSwipeHintVisible(int count) async {
    await LocalStorageService.setInt(swipeHintVisibleKey, count);
    log('setSwipeHintVisible updated: $count');
  }

  /// Retrieves the current count for the visibility of the swipe hint.
  /// Returns an integer representing the number of times the hint has been shown.
  static Future<int> isSwipeHintVisible() async {
    final isSwipeHintVisible =
        await LocalStorageService.getInt(swipeHintVisibleKey);
    log('isSwipeHintVisible: $isSwipeHintVisible');
    return isSwipeHintVisible ?? 0;
  }
}
