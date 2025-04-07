import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/user/ticket/widgets/ticket_history_appbar.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/extensions/string/string_extensions.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:iconsax/iconsax.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class AttendenceTicketHistoryScreen extends StatefulWidget {
  const AttendenceTicketHistoryScreen({super.key});

  @override
  _AttendenceTicketHistoryScreenState createState() =>
      _AttendenceTicketHistoryScreenState();
}

class _AttendenceTicketHistoryScreenState
    extends State<AttendenceTicketHistoryScreen> {
  final reportController = Get.find<TicketController>();
  final accessController = Get.find<AccessController>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            adjustHieght(10),
            const AttendenceTicketHistoryAppBar(title: 'Report History'),
            Align(
                alignment: Alignment.topCenter,
                child: Obx(() => CustomExpansionTileWidget(
                      whileTap: (value) {
                        reportController.attachmentDropDown.value = value;
                      },
                      isBorder: false,
                      children: [
                        Obx(() {
                          final documents =
                              reportController.reportDetail.value.document ??
                                  [];
                          return documents.isNotEmpty
                              ? Container(
                                  decoration:
                                      const BoxDecoration(color: kwhite),
                                  height: 70.h,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                    itemCount: documents.length,
                                    itemBuilder: (context, index) {
                                      final document = documents[index];
                                      return GestureDetector(
                                          onTap: () {
                                            openDocument(
                                                document, context, documents);
                                          },
                                          child: Container(
                                            width: 70.w,
                                            // height: 70.h,
                                            margin: const EdgeInsets.only(
                                                right: 10),
                                            decoration: BoxDecoration(
                                              color: kneon.withOpacity(0.05),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              border: Border.all(
                                                  color: kneon.withOpacity(0.3),
                                                  width: 1.5),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: kneon.withOpacity(0.1),
                                                  blurRadius: 10,
                                                  offset: const Offset(0, 4),
                                                ),
                                              ],
                                            ),
                                            child: Stack(
                                              children: [
                                                // Background pattern (optional)
                                                Positioned(
                                                  right: -10,
                                                  bottom: -10,
                                                  child: Icon(
                                                    Icons.file_copy_outlined,
                                                    size: 50.sp,
                                                    color:
                                                        kneon.withOpacity(0.1),
                                                  ),
                                                ),
                                                // Main content
                                                Center(
                                                  child: Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons.insert_drive_file,
                                                        color: kneon,
                                                        size: 32.sp,
                                                      ),
                                                      SizedBox(height: 4.h),
                                                      Text(
                                                        document
                                                            .split('.')
                                                            .last, // Or any other text you want to show
                                                        style: TextStyle(
                                                          color: kneon,
                                                          fontSize: 10.sp,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ));
                                    },
                                  ),
                                )
                              : SizedBox(
                                  child: Text(
                                  'No Attachments Found',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium
                                      ?.copyWith(color: kGreyNormal),
                                ));
                        }),
                      ],
                      child: Container(
                        color: kwhite,
                        width: double.infinity,
                        height: 35.h,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Attachments',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 500),
                                transitionBuilder: (child, animation) =>
                                    RotationTransition(
                                  turns: reportController
                                          .attachmentDropDown.value
                                      ? animation
                                      : animation
                                          .drive(Tween(begin: 1.0, end: 0.0)),
                                  child: child,
                                ),
                                child: Container(
                                  key: ValueKey(reportController
                                      .attachmentDropDown.value),
                                  width: 38.h,
                                  height: 38.h,
                                  decoration: BoxDecoration(
                                    borderRadius: kBorderRadius5,
                                    border: Border.all(
                                        color: kgrey.withOpacity(0.3)),
                                    color: knill,
                                  ),
                                  child: Icon(
                                    reportController.attachmentDropDown.value
                                        ? Iconsax.arrow_square_up
                                        : Iconsax.arrow_square_down,
                                    color: kgrey,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ))),
            adjustHieght(5),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Expanded(
                    child: Obx(() => reportController
                            .fetchConversationLoading.value
                        ? Align(
                            alignment: Alignment.bottomCenter,
                            child: ChatShimmerLoader(
                              itemCount: 5,
                              baseColor: klightred,
                              highlightColor: kneon.withOpacity(0.1),
                            ),
                          )
                        : ListView.builder(
                            reverse: true,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 5),
                            itemCount: (reportController.reportDetail.value
                                        .conversations?.length ??
                                    0) +
                                1,
                            itemBuilder: (context, index) {
                              if (index ==
                                  reportController.reportDetail.value
                                      .conversations?.length) {
                                return const SizedBox(height: 80);
                              }
                              final message = reportController
                                  .reportDetail.value.conversations?.reversed
                                  .toList()[index];
                              final isUser = reportController.fromAdmin
                                  ? (message?.respondedFrom != null)
                                  : (message?.reportedFrom != null);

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
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 5),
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
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                              fontSize: 11,
                                              color: kGreyNormal,
                                            ),
                                      ),
                                    ),
                                    adjustHieght(10)
                                  ],
                                ),
                              );
                            },
                          )),
                  ),
                  Obx(
                    () => (reportController.reportDetail.value.status ==
                                'pending' &&
                            (!reportController.fromAdmin ||
                                (reportController.fromAdmin &&
                                    accessController
                                        .accessToReportManagementReplay
                                        .isTrue)))
                        ? Container(
                            //  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.1),
                                  spreadRadius: 1,
                                  blurRadius: 10,
                                  offset: const Offset(0, -1),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: SizedBox(
                                      height: 45,
                                      child: TextFormField(
                                        controller: reportController.reportData,
                                        onChanged: (value) {
                                          reportController
                                              .disableUserInteractionOnReportChat();
                                        },
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        decoration: InputDecoration(
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                            horizontal: 16,
                                            vertical: 8, // Reduced from default
                                          ),
                                          hintText: "Type your message...",
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            borderSide:
                                                const BorderSide(color: kneon),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            borderSide:
                                                const BorderSide(color: kneon),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(24),
                                            borderSide:
                                                const BorderSide(color: kneon),
                                          ),
                                          filled: true,
                                          fillColor: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  adjustWidth(10),
                                  reportController.reportRespondLoading.value
                                      ? const SizedBox(
                                          width: 25,
                                          height: 25,
                                          child: CircularProgressIndicator(
                                            color: kneon,
                                            strokeWidth: 3,
                                          ),
                                        )
                                      : Material(
                                          color: Colors.transparent,
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(50),
                                            onTap: () {
                                              reportController.reportRespond();
                                              FocusScope.of(context).unfocus();
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(10),
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: kneon,
                                              ),
                                              child: const Icon(
                                                Icons.send_rounded,
                                                color: Colors.white,
                                                size: 22,
                                              ),
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  width: 120.w,
                                  height: 2.h,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        // width: 2,
                                        color: kgrey.withOpacity(0.3),
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: 10,
                                  height: 10,
                                  decoration: const BoxDecoration(
                                    color: kneon,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                Text(
                                  (reportController.reportDetail.value.status ??
                                          '')
                                      .capitalizeFirstChar(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displayMedium
                                      ?.copyWith(color: kneon),
                                ),
                                Container(
                                  width: 120.w,
                                  height: 2.h,
                                  decoration: BoxDecoration(
                                    border: Border(
                                      top: BorderSide(
                                        color: kgrey.withOpacity(0.3),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openDocument(String url, BuildContext context, List<String> urls) {
    String fileType =
        url.split('.').last.toLowerCase(); // Extract file extension
    if (fileType == 'pdf') {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            primary: true,
            appBar: AppBar(
              surfaceTintColor: knill,
              title: Text(
                'PDF Viewer',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(fontSize: 19),
              ),
            ),
            body: SfPdfViewer.network(
              url,
              canShowPageLoadingIndicator: true,
              key: _pdfViewerKey,
            ),
          ),
        ),
      );
    } else if (['jpg', 'jpeg', 'png'].contains(fileType)) {
      urls = List.from(urls);
      urls.removeWhere((e) => e.split('.').last == 'pdf');
      int index = urls.indexWhere((e) => e == url);
      GoRouter.of(context).pushNamed(
        Routes.slidablePhotoGallery,
        extra: {
          'images': urls, // Passing only one image, modify as needed
          'memory': false,
          'initial': index == -1 ? 0 : index
        },
      );
    } else {
      // Handle unsupported file types if necessary
      print("Unsupported file type: $fileType");
    }
  }
}

final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
