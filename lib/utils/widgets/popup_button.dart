import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PopupBackButton extends StatelessWidget {
  final VoidCallback? onTap;
  final String? title;
  const PopupBackButton({super.key, this.onTap, this.title});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding:
              const EdgeInsets.only(left: 20, top: 15, bottom: 15, right: 10),
          child: GestureDetector(
            onTap: onTap ?? () => GoRouter.of(context).pop(),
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
        ),
        Expanded(
          child: Text(
            title ?? '',
            style: Theme.of(context).textTheme.displayMedium,
          ),
        )
      ],
    );
  }
}
