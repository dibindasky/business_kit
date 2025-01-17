import 'dart:ui';

import 'package:flutter/material.dart';

class MessageSelection extends StatelessWidget {
  const MessageSelection(
      {super.key,
      required this.child,
      required this.show,
      this.sigmaX = 2,
      this.sigmaY = 2});

  final Widget child;
  final bool show;
  final double sigmaX;
  final double sigmaY;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Visibility(visible: !show, child: child),
        Visibility(
          visible: show,
          child: ClipRRect(
            child: BackdropFilter(
              blendMode: BlendMode.overlay,
              filter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
