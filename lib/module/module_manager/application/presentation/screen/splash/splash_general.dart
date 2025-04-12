import 'package:animate_do/animate_do.dart';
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
  NotificationServices notificationServices = NotificationServices();

  @override
  void initState() {
    super.initState();
    notificationServices.requestNotificationPermission();
    notificationServices.forgroundMessage();
    notificationServices.firebaseInit(context);
    notificationServices.setupInteractMessage(context);
    notificationServices.isTokenRefresh();
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _navigateToSignInPage(context);
    });
    return Scaffold(
      body: FadeInUp(
        duration: const Duration(milliseconds: 800),
        delay: const Duration(milliseconds: 800),
        child: Center(
          child: Image.asset('asset/images/Bizkit.png', color: kneonShade2),
        ),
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
