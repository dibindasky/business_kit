import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/ticket/ticket_controller.dart';
import 'package:bizkit/module/attendence/domain/model/leaves/leaves_responce/request.dart';
import 'package:bizkit/utils/animations/custom_expansion_view_more_less_buttons.dart';
import 'package:bizkit/utils/animations/expansion_tile.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../../../../../../../utils/constants/colors.dart';
import 'appbar.dart';

class AttendenceMsLeaveRequestDetailedViewScreen extends StatelessWidget {
  final Request? leaveRequests;

  const AttendenceMsLeaveRequestDetailedViewScreen({
    super.key,
    this.leaveRequests,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 5),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AttendenceMsLeavesAppbar(
                  title: 'Leave Request Details',
                  fromDetail: true,
                ),
                adjustHieght(20.h),

                /// Leave Type
                _buildDetailSection(
                  context,
                  title: 'Leave Type',
                  value: leaveRequests?.leaveCategory ?? 'N/A',
                ),
                adjustHieght(10.h),
                _buildDetailSection(context,
                    title: 'Leave Status',
                    value: leaveRequests?.status ?? 'N/A'),
                adjustHieght(10.h),
                if ((leaveRequests?.customDates?.length ?? 0) > 1)
                  CustomExpansionTileWidget(
                    borderColor: kGrayLight,
                    child: Padding(
                      padding: const EdgeInsets.all(0.0),
                      child: Card(
                        elevation: 0,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 5),
                          child: Row(
                            children: [
                              adjustWidth(10.w),
                              Text(
                                'Applied Dates',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(),
                              ),
                              const Spacer(),
                              const Icon(Icons.arrow_drop_down_outlined),
                            ],
                          ),
                        ),
                      ),
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Wrap(
                          spacing: 6.0,
                          runSpacing: 0.0,
                          children: leaveRequests?.customDates
                                  ?.map<Widget>((date) => Chip(
                                        label: Text(
                                          date,
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(fontSize: 11.sp),
                                        ),
                                        side: BorderSide.none,
                                        backgroundColor: kneon.withOpacity(0.2),
                                        elevation: 2,
                                      ))
                                  .toList() ??
                              [],
                        ),
                      )
                    ],
                  ),

                /// Date Section
                if ((leaveRequests?.customDates?.length ?? 0) == 1 ||
                    (leaveRequests?.fromDate?.isNotEmpty ?? false) ||
                    (leaveRequests?.toDate?.isNotEmpty ?? false))
                  _buildDateSection(context),

                adjustHieght(10.h),

                /// Leave Type
                _buildDetailSection(context,
                    title: 'Applied On',
                    value: DateTimeFormater.formatTimeAMPMDate(
                        leaveRequests?.createdAt)),
                adjustHieght(10.h),

                /// Reason Section
                _buildDetailSection(
                  context,
                  title: 'Reason',
                  value: leaveRequests?.reason ?? 'No reason provided',
                  height: 140.h,
                ),
                adjustHieght(20.h),

                /// Attachments Section
                _buildAttachmentsSection(context),

                adjustHieght(35.h),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Generic Detail Section
  Widget _buildDetailSection(BuildContext context,
      {required String title, required String value, double height = 40}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(fontSize: 14.sp),
        ),
        adjustHieght(5.h),
        Card(
          elevation: 0,
          child: Container(
            width: 320.w,
            height: height,
            decoration: BoxDecoration(borderRadius: kBorderRadius5),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                value,
                style: Theme.of(context).textTheme.displaySmall,
                overflow: TextOverflow.ellipsis,
                maxLines: 7,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Date Section
  Widget _buildDateSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date',
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(fontSize: 14.sp),
        ),
        adjustHieght(5.h),
        Row(
          children: [
            _buildDateCard(context, 'From:', leaveRequests?.fromDate ?? 'N/A'),
            adjustWidth(10.w),
            _buildDateCard(context, 'To:', leaveRequests?.toDate ?? 'N/A'),
          ],
        ),
      ],
    );
  }

  /// Individual Date Card
  Widget _buildDateCard(BuildContext context, String label, String date) {
    return Card(
      elevation: 0,
      child: Container(
        width: 150.w,
        height: 50.h,
        decoration: BoxDecoration(borderRadius: kBorderRadius5),
        child: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: Theme.of(context).textTheme.displaySmall),
              adjustHieght(4.h),
              Text(date, style: Theme.of(context).textTheme.displaySmall),
            ],
          ),
        ),
      ),
    );
  }

  /// Attachments Section
  Widget _buildAttachmentsSection(BuildContext context) {
    if (leaveRequests?.attachments == null ||
        leaveRequests!.attachments!.isEmpty) {
      return const SizedBox();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Attachments:',
          style: Theme.of(context)
              .textTheme
              .displaySmall
              ?.copyWith(fontSize: 14.sp),
        ),
        adjustHieght(5.h),
        SizedBox(
          height: 70.h,
          child: ListView.separated(
            separatorBuilder: (context, index) => kWidth5,
            scrollDirection: Axis.horizontal,
            itemCount: leaveRequests?.attachments?.length ?? 0,
            itemBuilder: (context, index) => AspectRatio(
              aspectRatio: 1.1,
              child: GestureDetector(
                onTap: () {
                  _openDocument(leaveRequests!.attachments![index], context,
                      leaveRequests!.attachments!);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: kBorderRadius10,
                    border: Border.all(color: klightgrey, width: 0.9),
                  ),
                  child: NetworkImageWithLoader(
                    radius: 10,
                    leaveRequests?.attachments?[index] ?? '',
                    fit: BoxFit.cover,
                    errorWidget: Image.asset(
                      attendenceSolidPdfImg,
                      height: 40,
                      color: kneon,
                    ),
                  ),
                ),
              ),
            ),
          ),
        )
      ],
    );
  }
}

final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

void _openDocument(String url, BuildContext context, List<String> urls) {
  String fileType = url.split('.').last.toLowerCase(); // Extract file extension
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
    urls.removeWhere((e) => e == url);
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
