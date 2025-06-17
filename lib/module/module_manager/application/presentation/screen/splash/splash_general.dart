import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/route_generator.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/service/firebase_notification_api/firebase_messaging.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ScreenGeneralSplash extends StatefulWidget {
  const ScreenGeneralSplash({super.key});

  @override
  State<ScreenGeneralSplash> createState() => _ScreenGeneralSplashState();
}

class _ScreenGeneralSplashState extends State<ScreenGeneralSplash> {
  final NotificationServices _notificationServices = NotificationServices();

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    try {
      // Initialize the notification service
      await _notificationServices.initialize(navigatorKey);

      // Request permissions
      bool permissionGranted =
          await _notificationServices.requestNotificationPermission();

      if (permissionGranted) {
        // Setup initial message handling (for app launch from notification)
        await _notificationServices.setupInitialMessage();

        // Get and store the FCM token
        // String? token = await _notificationServices.getDeviceToken();
        // if (token != null) {
        //   print('FCM Token: $token');
        //   // Send token to your server if needed
        // }
      } else {
        print('Notification permission denied');
        // Handle permission denial (show dialog, etc.)
      }
    } catch (e) {
      print('Error initializing notifications: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToSignInPage(context);
    });

    return Scaffold(
      body: Stack(
        children: [
          // Splash image with animation
          Center(
            child: FadeInUp(
              duration: const Duration(milliseconds: 800),
              delay: const Duration(milliseconds: 800),
              child: Image.asset(
                'asset/images/Bizkit.png',
                color: kneonShade2,
              ),
            ),
          ),

          // Version text at the bottom center
          const Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: Text(
              'V1.0.1',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToSignInPage(BuildContext context) async {
    Future.delayed(const Duration(milliseconds: 2000), () {
      // GoRouter.of(context).pushReplacementNamed(Routes.taskNavbar);
      Get.find<AuthenticationController>().checkOnBoarding(context);
      sizeFinder(context);
    });
  }
}
