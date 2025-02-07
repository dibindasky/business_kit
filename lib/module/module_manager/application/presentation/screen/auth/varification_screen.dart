import 'package:bizkit/module/module_manager/application/controller/auth_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:bizkit/utils/snackbar/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class VarificationScreen extends StatefulWidget {
  const VarificationScreen({super.key, required this.islogin});
  final bool islogin;

  @override
  State<VarificationScreen> createState() => _VarificationScreenState();
}

class _VarificationScreenState extends State<VarificationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  void navigateToNextScreen() {
    if (!_controller.isCompleted) {
      // Check if animation hasn't completed yet
      _controller.stop(); // Stop the animation
      final authController = Get.find<AuthenticationController>();
      authController.chooseModule(context);
      showCustomToast(
        message: widget.islogin
            ? 'User Logged In Successfully'
            : 'User Registered Successfully',
      );
    }
  }

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.linear,
    ))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          final authController = Get.find<AuthenticationController>();
          authController.chooseModule(context);
          showCustomToast(
            message: widget.islogin
                ? 'User Logged In Successfully'
                : 'User Registered Successfully',
          );
        }
      });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          tileMode: TileMode.clamp,
          colors: [
            kneon,
            kneon,
            kneonDark,
            kneonDark,
            kneon,
            kneon,
          ],
          stops: [
            0.0,
            0.3,
            0.45,
            0.55,
            0.7,
            1.0,
          ],
        ),
      ),
      child: Column(
        children: [
          Expanded(
            child:
                Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              SizedBox(
                  height: 200,
                  width: 200,
                  child:
                      Image.asset('asset/module/module_manager/Layer 1 2.png')),
              kHeight30,
              Text(
                'Verification complete',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontSize: 23),
              ),
              kHeight10,
              Text('Your Phone number has been verified',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 12)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: navigateToNextScreen,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) {
                  return Container(
                    height: 50,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      // border: Border.all(color: kwhite),
                      borderRadius: BorderRadius.circular(30),
                      color: kwhite,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          spreadRadius: 1,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                        BoxShadow(
                          color: kneonDark.withOpacity(0.1),
                          spreadRadius: 2,
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Stack(
                      children: [
                        Container(
                          height: 50,
                          width: MediaQuery.of(context).size.width *
                              _animation.value,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: kneon,
                          ),
                        ),
                        Center(
                          child: Text(
                            'Continue (${(4 * (1 - _animation.value)).toStringAsFixed(0)}s)',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  color: _animation.value > 0.5
                                      ? Colors.black
                                      : Colors.black,
                                ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          kHeight30,
        ],
      ),
    ));
  }
}
