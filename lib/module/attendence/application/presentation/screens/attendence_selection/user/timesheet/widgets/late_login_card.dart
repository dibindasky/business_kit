import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/module/biz_card/application/presentation/widgets/custom_expanstion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LeaveTimeSheetCard extends StatelessWidget {
  final Request request;

  const LeaveTimeSheetCard({
    super.key,
    required this.request,
  });

  @override
  Widget build(BuildContext context) {
    final Color color = request.status == 'rejected'
        ? kred
        : request.status == 'approved'
            ? kgreen
            : kyellow;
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
                    request.leaveCategory ?? '',
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    (request.status ?? '').toUpperCase(),
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(color: color),
                  ),
                ],
              ),
              adjustHieght(8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Icon(
                    Icons.shopping_bag,
                    color: color,
                  ),
                  adjustWidth(10.h),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reason',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: 13.sp),
                        ),
                        adjustHieght(4),
                        Text(
                          request.reason ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(color: kGreyNormal),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (request.rejectedReason?.isNotEmpty ?? false) adjustHieght(4),
              if (request.rejectedReason?.isNotEmpty ?? false)
                Wrap(
                  children: [
                    Text(
                      'Reason for rejection',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 13.sp),
                    ),
                    Text(
                      request.rejectedReason ?? "",
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(color: kGreyNormal),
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
