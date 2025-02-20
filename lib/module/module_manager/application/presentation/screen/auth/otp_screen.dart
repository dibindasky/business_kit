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
import 'package:flutter_screenutil/flutter_screenutil.dart';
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

  void handleResend() async {
    final controller = Get.find<AuthenticationController>();
    final profileController = Get.find<ProfileController>();

    if (_canResend) {
      if (widget.route != null) {
        if (widget.route == Routes.editProfile) {
          // Handle profile edit resend
          if (widget.isEmail) {
            await profileController.updateEmail(
              context,
              true,
            );
          } else {
            await profileController.updatePhone(
              context,
              true,
            );
          }
          startTimer();
        }
      } else {
        // Handle login/register resend
        try {
          if (controller.otpFromRegisterUser.value) {
            await controller.registerUser(
              context,
              authPostModel: controller.registerPostModel.value,
              isResend: true,
            );
          } else {
            await controller.loginUser(
              context,
              authPostModel: controller.registerPostModel.value,
              emailLogin: widget.isEmail,
              isResend: true,
            );
          }

          startTimer();
        } catch (e) {
          showCustomToast(
            message: 'Failed to resend OTP. Please try again.',
            backgroundColor: kred,
          );
        }
      }
    } else {
      showCustomToast(
        message:
            "Please wait for $_currentTime seconds before requesting a new OTP",
        backgroundColor: kred,
      );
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
              adjustHieght(10.h),
              GestureDetector(
                onTap: () => GoRouter.of(context).pop(),
                child: CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.onSecondary,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: Icon(
                      Icons.arrow_back_ios,
                      color: Theme.of(context).colorScheme.onTertiary,
                      size: 19,
                    ),
                  ),
                ),
              ),
              adjustHieght(80),
              Text('We have sent an OTP',
                  style: Theme.of(context).textTheme.headlineLarge),
              adjustHieght(20),
              Text(
                  ' Enter the OTP sent to your\n ${widget.isEmail ? 'email address' : 'phone number'}.',
                  style: Theme.of(context).textTheme.titleSmall),
              adjustHieght(5),
              Flash(
                animate: true,
                child: Text('Please note that the OTP will expire in 5 minutes',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 11.sp, color: kGreyNormal)),
              ),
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
                    'Didn\'t receive the OTP ? ',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  GestureDetector(
                    onTap: handleResend,
                    child: FadeIn(
                      animate: true,
                      child: Text(
                        _canResend
                            ? 'Resend OTP'
                            : 'Resend OTP (${_currentTime}s)',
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
                    profileController.otpChangingLoading.value ||
                    controller.loadingResendOtp.value) {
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
