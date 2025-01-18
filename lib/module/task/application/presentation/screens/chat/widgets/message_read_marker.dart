import 'package:bizkit/module/task/domain/model/chat/message.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MessageReadMarker extends StatelessWidget {
  const MessageReadMarker({
    super.key,
    required this.read,
    this.pending = false,
    required this.message,
  });

  final bool read;
  final bool pending;
  final Message message;

  @override
  Widget build(BuildContext context) {
    // bool resend = false;
    // if(DateTimeFormater.)
    return SizedBox(
      height: 15.sp,
      width: 15.sp,
      child: FittedBox(
        child: read
            ? checkMark(kblue)
            : !pending
                ? checkMark(kblack.withOpacity(0.5))
                : Icon(Icons.pending_outlined, color: kblack.withOpacity(0.5)),
      ),
    );
  }

  Stack checkMark(Color color) {
    return Stack(
      children: [
        Icon(Icons.check, color: color),
        Positioned(left: 5, child: Icon(Icons.check, color: color)),
      ],
    );
  }
}
