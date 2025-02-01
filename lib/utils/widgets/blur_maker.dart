import 'dart:ui';

import 'package:flutter/widgets.dart';

class BlurMaker extends StatelessWidget {
  const BlurMaker(
      {super.key,
      required this.child,
      required this.show,
      this.borderRadius,
      this.sigmaX = 5,
      this.sigmaY = 5});

  final Widget child;
  final bool show;
  final double sigmaX;
  final double sigmaY;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Visibility(visible: !show, child: child),
        Visibility(
          visible: show,
          child: ClipRRect(
            borderRadius: borderRadius ?? BorderRadius.zero,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
