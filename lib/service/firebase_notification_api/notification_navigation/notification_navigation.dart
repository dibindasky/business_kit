part of '../firebase_messaging.dart';

class NotificationNavigation {
  static navigationBasedOnNotificationData(Map<String, dynamic> data,
      {GlobalKey<NavigatorState>? navigatorKey}) async {
    // Implement your navigation logic based on the notification data
    // For example, you might want to navigate to a specific screen
    // using a navigation service or a navigator key.

    if (navigatorKey?.currentState == null ||
        navigatorKey?.currentContext == null) return;

    switch (data['notification_type']) {
      /// [Module] Task notification
      case 'task_notification':
        await Get.find<ModuleController>().chooseModule(
            navigatorKey!.currentContext!,
            module: Module.task,
            navigateToModule: false);
        if (data['task_id'] != null &&
            data['action'] != 'new_task_assigned' &&
            data['action'] != 'new_quick_task_assigned') {
          GoRouter.of(navigatorKey.currentContext!).goNamed(Routes.taskDeail,
              pathParameters: {'taskId': data['task_id']},
              extra: {'fromNotification': true});
        } else {
          switch (data['action']) {
            case 'new_task_assigned':
              GoRouter.of(navigatorKey.currentContext!)
                  .goNamed(Routes.taskNavbar);
              break;
            case 'new_quick_task_assigned':
              GoRouter.of(navigatorKey.currentContext!)
                  .goNamed(Routes.taskNavbar);
              break;
            default:
              GoRouter.of(navigatorKey.currentContext!)
                  .goNamed(Routes.taskNavbar);
          }
        }
        break;

      /// [Module] Attendance notification
      case 'attendance_notification':
        Get.find<ModuleController>().chooseModule(navigatorKey!.currentContext!,
            module: Module.attendance, navigateToModule: false);
        GoRouter.of(navigatorKey.currentContext!)
            .goNamed(Routes.attendenceNavbar);
        break;

      /// [Module] Bizcard notification
      case 'bizcard_notification':
        Get.find<ModuleController>().chooseModule(navigatorKey!.currentContext!,
            module: Module.card, navigateToModule: false);
        GoRouter.of(navigatorKey.currentContext!).goNamed(Routes.bizCardNavbar);
        break;

      default:
        GoRouter.of(navigatorKey!.currentContext!).goNamed(Routes.initial);
    }
  }
}
