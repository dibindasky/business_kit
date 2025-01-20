import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

class NoAccessErrorTaskWidget extends StatelessWidget {
  const NoAccessErrorTaskWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(forbiddenImage),
        Text(
            'You are no longer part of this task \nor you have no access to view this task',
            style: Theme.of(context).textTheme.displaySmall,
            textAlign: TextAlign.center)
      ],
    );
  }
}
