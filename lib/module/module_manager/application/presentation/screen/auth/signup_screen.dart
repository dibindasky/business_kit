import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/module_manager/domain/model/auth/auth_postmodel/auth_postmodel.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/formating/text_input_formating.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/text_field/textform_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class ScreenSignUp extends StatefulWidget {
  const ScreenSignUp({super.key});

  @override
  State<ScreenSignUp> createState() => _ScreenSignUpState();
}

class _ScreenSignUpState extends State<ScreenSignUp>
    with SingleTickerProviderStateMixin {
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController rePasswordController = TextEditingController();
  final GlobalKey<FormState> personalSignup = GlobalKey();

  int showPassword = 0;
  bool tapOnPassword = false;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthenticationController>();
    final internetConnectinController =
        Get.find<InternetConnectionController>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: knill,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SingleChildScrollView(
          child: FadeIn(
            duration: const Duration(milliseconds: 700),
            delay: const Duration(milliseconds: 200),
            child: Form(
              key: personalSignup,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  adjustHieght(khieght * 0.05),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      'Sign up',
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  adjustHieght(khieght * .02),
                  CustomTextFormField(
                    onTap: () {
                      setState(() {
                        tapOnPassword = false;
                      });
                    },
                    labelText: 'Name',
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    onTapOutside: () {
                      FocusScope.of(context).unfocus();
                    },
                    inputFormatters: [AlphabeticInputFormatter()],
                    controller: nameController,
                    validate: Validate.notNull,
                    textCapitalization: TextCapitalization.words,
                    inputType: TextInputType.text,
                  ),
                  adjustHieght(10.h),
                  CustomTextFormField(
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    onTap: () {
                      setState(() {
                        tapOnPassword = false;
                      });
                    },
                    validate: Validate.phone,
                    maxlegth: 10,
                    labelText: 'Mobile Number',
                    controller: mobileController,
                    onTapOutside: () {
                      FocusScope.of(context).unfocus();
                    },
                    inputType: TextInputType.number,
                  ),
                  adjustHieght(10.h),
                  CustomTextFormField(
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    onTap: () {
                      setState(() {
                        tapOnPassword = false;
                      });
                    },
                    validate: Validate.email,
                    labelText: 'Mail',
                    onTapOutside: () {
                      FocusScope.of(context).unfocus();
                    },
                    controller: emailIdController,
                    inputType: TextInputType.emailAddress,
                    // onChanaged: (value) =>
                    //     formatWebsiteUrl(value, emailIdController),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.linear,
                    height: tapOnPassword ? null : 0,
                    child: tapOnPassword
                        ? Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Text(
                              maxLines: 3,
                              'Password must contain at least 8 characters, including lowercase & uppercase letters, numbers, and special characters',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(fontSize: 11),
                            ),
                          )
                        : kempty,
                  ),
                  kHeight10,
                  CustomTextFormField(
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    onTap: () {
                      setState(() {
                        tapOnPassword = true;
                      });
                    },
                    obscureText: showPassword != 1,
                    validate: Validate.password,
                    labelText: 'Password',
                    onTapOutside: () {
                      FocusScope.of(context).unfocus();
                    },
                    suffixIcon: IconButton(
                        onPressed: () {
                          if (showPassword == 1) {
                            showPassword = 0;
                          } else if (showPassword == 0) {
                            showPassword = 1;
                          }
                          setState(() {});
                        },
                        icon: Icon(showPassword == 1
                            ? Icons.remove_red_eye_sharp
                            : Icons.remove_red_eye_outlined)),
                    controller: passwordController,
                  ),
                  adjustHieght(10.h),
                  CustomTextFormField(
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: showPassword != 2,
                    validate: Validate.rePassword,
                    labelText: 'Confirm Password',
                    onTap: () {
                      setState(() {
                        tapOnPassword = true;
                      });
                    },
                    onTapOutside: () {
                      FocusScope.of(context).unfocus();
                    },
                    password: passwordController,
                    suffixIcon: IconButton(
                        onPressed: () {
                          if (showPassword == 2) {
                            showPassword = 0;
                          } else if (showPassword == 0) {
                            showPassword = 2;
                          }
                          setState(() {});
                        },
                        icon: Icon(showPassword == 2
                            ? Icons.remove_red_eye_sharp
                            : Icons.remove_red_eye_outlined)),
                    controller: rePasswordController,
                  ),
                  adjustHieght(khieght * .01),
                  InkWell(
                    onTap: () {
                      // FocusScope.of(context).unfocus();
                      GoRouter.of(context)
                          .pushNamed(Routes.loginPage)
                          .then((onValue) {
                        FocusScope.of(context).unfocus();
                      });
                    },
                    child: Center(
                      child: Text.rich(
                        TextSpan(
                          text: 'Already have an account ? ',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(
                                  fontSize: 14, fontWeight: FontWeight.w600),
                          children: [
                            TextSpan(
                              text: 'Login',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: kneon),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  adjustHieght(khieght * .04),
                  Obx(() {
                    return controller.loadingregister.value
                        ? const LoadingAnimation()
                        : GestureDetector(
                            onTap: () {
                              tapOnPassword = false;

                              if (internetConnectinController
                                  .isConnectedToInternet.value) {
                                if (personalSignup.currentState!.validate()) {
                                  controller.registerUser(context,
                                      authPostModel: AuthPostmodel(
                                          password: passwordController.text,
                                          email: emailIdController.text,
                                          name: nameController.text,
                                          phoneNumber:
                                              '+91${mobileController.text}'));

                                  //log('${AuthPostmodel(password: passwordController.text, email: emailIdController.text, name: nameController.text, phoneNumber: '+91${mobileController.text}')}');
                                  // context.read<SignUpBloc>().add(
                                  //       SignUpEvent.sendOtp(
                                  //         emailModel: EmailModel(
                                  //             email: emailIdController.text.trim()),
                                  //         isBusiness: false,
                                  //       ),
                                  //     );
                                }
                              } else {
                                showCustomToast(
                                  message:
                                      'You must be online to sign up. Please check your internet connection.',
                                  backgroundColor: kred,
                                );
                              }
                            },
                            child: Container(
                              width: double.infinity,
                              height: 55,
                              decoration: BoxDecoration(
                                  color: kneonShade,
                                  borderRadius: BorderRadius.circular(30)),
                              child: Center(
                                  child: Text(
                                'SignUp',
                                style: Theme.of(context).textTheme.titleMedium,
                              )),
                            ),
                          );
                  }),
                  adjustHieght(70),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
