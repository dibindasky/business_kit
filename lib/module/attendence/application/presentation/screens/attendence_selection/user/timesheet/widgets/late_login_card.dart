import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class LateLoginCard extends StatelessWidget {
  final int duration;
  final String reason;
  final String approvedBy;

  const LateLoginCard({
    Key? key,
    required this.duration,
    required this.reason,
    required this.approvedBy,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Date',
                  style: Theme.of(context).textTheme.displaySmall,
                ),
                Text(
                  'Approved',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(color: kgreen),
                ),
              ],
            ),
            adjustHieght(8),
            Text(
              'Late Login by $duration Mins',
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            adjustHieght(8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reason',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    adjustHieght(4),
                    Text(
                      reason,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      'Approved By',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                    adjustHieght(4),
                    Text(
                      approvedBy,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
