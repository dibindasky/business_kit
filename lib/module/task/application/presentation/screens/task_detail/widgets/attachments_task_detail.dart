import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/loading_indicator/loading_animation.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/blur_maker.dart';
import 'package:flutter/material.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

class TaskDetailAttachmentsSection extends StatelessWidget {
  const TaskDetailAttachmentsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CreateTaskController>();

    return Card(
      elevation: 0,
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          borderRadius: kBorderRadius10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: () {
                    if (controller.isLoading.value) return;
                    GoRouter.of(context).pushNamed(Routes.taskAttachmetnsList,
                        extra: controller.singleTask.value.attachments ?? []);
                  },
                  child: Text(
                    'Attachments',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontSize: 14.sp),
                  ),
                ),

                const Spacer(),
                Obx(
                  () => controller.selectedAttachment.value
                      ? GestureDetector(
                          onTap: () {
                            controller.deleteAttachments(context);
                          },
                          child: controller.attachmentDeleteLoading.value
                              ? const SizedBox(
                                  height: 20,
                                  width: 50,
                                  child: LoadingAnimation())
                              : Text(
                                  'Delete',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ))
                      : GestureDetector(
                          onTap: () {
                            if (controller.isLoading.value) return;
                            GoRouter.of(context).pushNamed(
                                Routes.taskAttachmetnsList,
                                extra:
                                    controller.singleTask.value.attachments ??
                                        []);
                          },
                          child: const CircleAvatar(
                            radius: 13,
                            child: Icon(
                              size: 18,
                              Icons.arrow_forward,
                              // color: kneon,
                            ),
                          ),
                        ),
                )

                // Text(
                //   ' (Images,Pdf)',
                //   style: textThinStyle1.copyWith(fontSize: 8.sp),
                // ),
              ],
            ),
            const SizedBox(height: 10),
            Obx(
              () {
                const maxAttachmentsToShow = 5;

                if (controller.isLoading.value) {
                  return SizedBox(
                    height: 30.h,
                    child: ShimmerLoader(
                      height: 30.h,
                      itemCount: maxAttachmentsToShow,
                      width: 80.w,
                      scrollDirection: Axis.horizontal,
                      seprator: const SizedBox(width: 8),
                    ),
                  );
                } else if (controller.singleTask.value.attachments == null ||
                    controller.singleTask.value.attachments!.isEmpty) {
                  return Center(
                    child: Column(
                      children: [
                        Text('No attachments found',
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(fontSize: 11, color: kGreyNormal)),
                        adjustHieght(10.h),
                      ],
                    ),
                  );
                } else {
                  final listAttachment =
                      (controller.singleTask.value.attachments)
                          ?.reversed
                          .toList();

                  final displayAttachments =
                      listAttachment!.length > maxAttachmentsToShow
                          ? listAttachment.take(maxAttachmentsToShow).toList()
                          : listAttachment;

                  return SizedBox(
                    height: 90,
                    child: Row(
                      children: [
                        Expanded(
                          child: ListView.builder(
                            itemCount: displayAttachments.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              // If it's the last item and there are more attachments, show View More
                              // if (index >= displayAttachments.length) {
                              //   return Column(
                              //     children: [
                              //       GestureDetector(
                              //         onTap: () {
                              //           GoRouter.of(context).pushNamed(
                              //               Routes.taskAttachmetnsList,
                              //               extra: controller.singleTask.value
                              //                       .attachments ??
                              //                   []);
                              //         },
                              //         child: Container(
                              //           width: 80.w,
                              //           height: 70.h,
                              //           margin: EdgeInsets.symmetric(
                              //               horizontal: 4.0.w, vertical: 0),
                              //           decoration: BoxDecoration(
                              //               borderRadius: kBorderRadius15,
                              //               border: Border.all(
                              //                   color: kGreyNormal
                              //                       .withOpacity(0.3))),
                              //           child: Center(
                              //             child: Text(
                              //               'View All',
                              //               style: Theme.of(context)
                              //                   .textTheme
                              //                   .displaySmall
                              //                   ?.copyWith(
                              //                       fontSize: 11.sp,
                              //                       color:
                              //                           kGreyNormal.withOpacity(
                              //                         0.6,
                              //                       )),
                              //             ),
                              //           ),
                              //         ),
                              //       ),
                              //     ],
                              //   );
                              // } // Normal attachment tiles
                              final attachment = displayAttachments[index];
                              return GestureDetector(
                                onTap: () {
                                  if (controller
                                      .selectedAttachmentsDatas.isNotEmpty) {
                                    controller.longPressOrOnTap(
                                        attachment.attachment ?? '');
                                  } else {
                                    _handleAttachmentTap(
                                      context,
                                      attachment.attachment ?? '',
                                      attachment.type ?? '',
                                      controller,
                                      index,
                                    );
                                  }
                                },
                                onLongPress: () {
                                  controller.longPressOrOnTap(
                                      attachment.attachment ?? '');
                                },
                                child: GetBuilder<CreateTaskController>(
                                  id: attachment.attachment,
                                  builder: (_) => AttachmentTile(
                                    isSelected: controller
                                        .selectedAttachmentsDatas
                                        .contains(attachment.attachment ?? ''),
                                    attachmet: attachment.attachment ??
                                        'No Attachment',
                                    type: attachment.type ?? 'Unknown Type',
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  void _handleAttachmentTap(BuildContext context, String attachment,
      String type, CreateTaskController controller, int index) {
    //  Filter out non-image attachments
    final imageAttachments = controller.singleTask.value.attachments?.reversed
            .toList()
            .where((att) =>
                att.type == 'jpg' || att.type == 'png' || att.type == 'image')
            .toList() ??
        [];

    final imageIndex = (imageAttachments).indexWhere(
      (element) => element.attachment == attachment,
    );

    if (type == 'pdf') {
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
              canShowPageLoadingIndicator: true,
              attachment,
              key: _pdfViewerKey,
            ),
          ),
        ),
      );
    } else if (type == 'image' || type == 'png' || type == 'jpg') {
      GoRouter.of(context).pushNamed(Routes.slidablePhotoGallery, extra: {
        'images': imageAttachments
            .map(
              (e) => e.attachment ?? '',
            )
            .toList(),
        'memory': false,
        'initial': imageIndex
      });
    } else {
      // Handle other types if needed
    }
  }
}

class AttachmentTile extends StatelessWidget {
  const AttachmentTile({
    required this.isSelected,
    super.key,
    required this.attachmet,
    required this.type,
  });
  final String attachmet;
  final String type;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlurMaker(
          show: isSelected,
          sigmaY: 2,
          sigmaX: 0.8,
          borderRadius: kBorderRadius15,
          child: Container(
            width: 80.w,
            height: 80.w,
            decoration:
                BoxDecoration(borderRadius: kBorderRadius15, color: kneon),
            // padding: EdgeInsets.symmetric(horizontal: 4.0.w, vertical: 4.w),
            margin: EdgeInsets.symmetric(horizontal: 4.0.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                type == 'pdf'
                    ? Expanded(
                        child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius15,
                          color: kblack,
                        ),
                        child: AbsorbPointer(
                          absorbing: true,
                          child: SfPdfViewer.network(
                            attachmet,
                            canShowScrollHead: false,
                            canShowPaginationDialog: false,
                            enableDoubleTapZooming: false,
                            canShowPageLoadingIndicator: false,
                          ),
                        ),
                      ))
                    : Expanded(
                        child: Container(
                          width: double.infinity,
                          height: 35.w,
                          decoration: BoxDecoration(
                            borderRadius: kBorderRadius15,
                          ),
                          child: NetworkImageWithLoader(
                            attachmet,
                            radius: 10,
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
        isSelected
            ? Positioned(
                left: 25,
                top: 25,
                child: CircleAvatar(
                  backgroundColor: kneon.withOpacity(0.4),
                  child: const Icon(
                    Icons.check,
                    size: 20,
                  ),
                ),
              )
            : kempty
      ],
    );
  }
}
