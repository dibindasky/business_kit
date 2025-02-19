import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/profile_controller/profile_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class ScreenOtpValidation extends StatefulWidget {
  const ScreenOtpValidation({super.key, required this.isEmail, this.route});

  final bool isEmail;
  final String? route;

  @override
  State<ScreenOtpValidation> createState() => _ScreenOtpValidationState();
}

class _ScreenOtpValidationState extends State<ScreenOtpValidation> {
  final int _timerDuration = 60;
  late Timer _timer;
  int _currentTime = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    setState(() {
      _currentTime = _timerDuration;
      _canResend = false;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_currentTime > 0) {
          _currentTime--;
        } else {
          _canResend = true;
          timer.cancel();
        }
      });
    });
  }

  void handleResend() {
    if (_canResend) {
      // Reset timer and disable resend button
      // startTimer();

      // TODO: Add your resend OTP logic here

      if (widget.isEmail) {
        // Implement email OTP resend
      } else {
        // Implement phone OTP resend
      }
    } else {
      showCustomToast(
          message:
              "Please wait for $_currentTime seconds before requesting a new OTP",
          backgroundColor: kred);
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    final profileController = Get.find<ProfileController>();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IconButton(
              //   onPressed: () {
              //     GoRouter.of(context).pop();
              //   },
              //   icon: const Icon(Icons.arrow_back_ios_new, color: kwhite),
              // ),
              adjustHieght(80),
              Text('We have sent an OTP',
                  style: Theme.of(context).textTheme.headlineLarge),
              adjustHieght(20),
              Text(
                  ' Enter the OTP sent to your\n ${widget.isEmail ? 'email address' : 'phone number'}',
                  style: Theme.of(context).textTheme.titleSmall),
              adjustHieght(20),
              Pinput(
                controller: controller.otpController,
                mainAxisAlignment: MainAxisAlignment.start,
                onCompleted: (value) {
                  verifyOtp(profileController, context, controller);
                },
                length: 4,
                defaultPinTheme: PinTheme(
                  width: kwidth * 0.11,
                  height: kwidth * 0.11,
                  textStyle: textHeadStyle1.copyWith(
                      fontSize: kwidth * .060, color: kblack),
                  decoration: BoxDecoration(
                    color: kwhite,
                    boxShadow: [
                      BoxShadow(
                        color: neonShade.withOpacity(0.03),
                        offset: const Offset(0, 6),
                        blurRadius: 6,
                        spreadRadius: 2,
                      ),
                    ],
                    border: Border.all(color: neonShade),
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
              ),
              adjustHieght(25),
              Row(
                children: [
                  Text(
                    'Didn\'t receive the code ? ',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  GestureDetector(
                    onTap: handleResend,
                    child: FadeIn(
                      animate: true,
                      child: Text(
                        _canResend ? 'Resend' : 'Resend (${_currentTime}s)',
                        style: TextStyle(
                          color: _canResend ? kneon : kGreyNormal,
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const Spacer(),
              Obx(() {
                if (controller.loadingOtpEmail.value ||
                    controller.loadingOtpPhone.value ||
                    profileController.otpChangingLoading.value) {
                  return const LoadingAnimation();
                }
                return kempty;
              }),
              const Spacer()
            ],
          ),
        ),
      ),
    );
  }

  void verifyOtp(ProfileController profileController, BuildContext context,
      AuthenticationController controller) {
    if (widget.route != null) {
      if (widget.route == Routes.editProfile) {
        widget.isEmail
            ? profileController.emailOtp(context,
                emailOtp: controller.otpController.text)
            : profileController.phoneOtp(context,
                phoneOtp: controller.otpController.text);
      }
    } else {
      if (controller.otpFromRegisterUser.value) {
        controller.verifyOtpEmailRegestration(context,
            otp: controller.otpController.text);
      } else {
        controller.verifyOtpLogin(context,
            otp: controller.otpController.text, isEmail: widget.isEmail);
      }
    }
  }
}
