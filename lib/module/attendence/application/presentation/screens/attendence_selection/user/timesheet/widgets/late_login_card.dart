import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/biz_card/application/presentation/widgets/custom_expanstion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class LeaveTimeSheetCard extends StatelessWidget {
  final Request request;

  const LeaveTimeSheetCard({
    super.key,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    return CustomExpansionTile(
      isBorder: false,
      isExpandable: false,
      child: Card(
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
                    'Leave',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  Text(
                    (request.status ?? '').toUpperCase(),
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: request.status == 'rejected'
                            ? kred
                            : request.status == 'approved'
                                ? kgreen
                                : kyellow),
                  ),
                ],
              ),
              adjustHieght(8),
              Text(
                request.leaveCategory ?? '',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              adjustHieght(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reason',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        adjustHieght(4),
                        Text(
                          request.reason ?? "",
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
