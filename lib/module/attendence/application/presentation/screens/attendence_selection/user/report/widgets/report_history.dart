import 'package:bizkit/module/attendence/application/controller/report/report_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/report/widgets/report_history_appbar.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AttendenceReportHistoryScreen extends StatefulWidget {
  const AttendenceReportHistoryScreen({super.key});

  @override
  _AttendenceReportHistoryScreenState createState() =>
      _AttendenceReportHistoryScreenState();
}

class _AttendenceReportHistoryScreenState
    extends State<AttendenceReportHistoryScreen> {
  final reportController = Get.find<ReportController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AttendenceReportHistoryAppBar(title: 'Report History'),
            Obx(() {
              final documents = reportController.reportDetail.value.document ?? [];
              return documents.isNotEmpty
                  ? SizedBox(
                      height: 80.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        itemCount: documents.length,
                        itemBuilder: (context, index) {
                          final document = documents[index];
                          return GestureDetector(
                            onTap: () {
                              // Handle document tap (open/download)
                            },
                            child: Container(
                              width: 70.w,
                              height: 70.h,
                              margin: const EdgeInsets.only(right: 10),
                              decoration: BoxDecoration(
                                color: kneon.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: kneon),
                              ),
                              child: Center(
                                child: Icon(
                                  Icons.insert_drive_file,
                                  color: kneon,
                                  size: 40.sp,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    )
                  : const SizedBox();
            }), 
            Expanded(
              child: Obx(() => reportController.fetchConversationLoading.value
                  ? const Center(child: LoadingAnimation())
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 5),
                      itemCount: reportController
                              .reportDetail.value.conversations?.length ??
                          0,
                      itemBuilder: (context, index) {
                        final message = reportController
                            .reportDetail.value.conversations?[index];
                        final isUser = message?.reportedFrom != null;

                        return Align(
                          alignment: isUser
                              ? Alignment.centerRight
                              : Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: isUser
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 240.w,
                                padding: const EdgeInsets.symmetric(
                                    vertical: 15, horizontal: 16),
                                margin: const EdgeInsets.symmetric(vertical: 5),
                                decoration: BoxDecoration(
                                  color: isUser
                                      ? klightred
                                      : kneon.withOpacity(0.1),
                                  borderRadius: BorderRadius.only(
                                    topLeft: const Radius.circular(24),
                                    topRight: const Radius.circular(24),
                                    bottomRight: isUser
                                        ? const Radius.circular(4)
                                        : const Radius.circular(24),
                                    bottomLeft: isUser
                                        ? const Radius.circular(24)
                                        : const Radius.circular(4),
                                  ),
                                ),
                                child: Text(
                                  message?.reportOrSolution ?? '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        color: isUser ? kred : null,
                                      ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    left: isUser ? 0 : 8,
                                    right: isUser ? 8 : 0),
                                child: Text(
                                  message?.time ?? '',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )),
            ),
            Obx(() => Padding(
                  padding: const EdgeInsets.all(10),
                  child: reportController.reportDetail.value.status == 'pending'
                      ? Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: reportController.reportData,
                                decoration: InputDecoration(
                                  hintText: "Type your message...",
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(24),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.send, color: kneon),
                              onPressed: () => reportController.reportRespond(),
                            ),
                          ],
                        )
                      :const SizedBox(),
                )),
          ],
        ),
      ),
    );
  }
}
