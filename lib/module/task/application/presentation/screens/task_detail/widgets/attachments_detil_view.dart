import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../../domain/model/task/get_task_responce/attachment.dart';

final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();

class ScreenTaskDetailAttachmentsDetailList extends StatelessWidget {
  const ScreenTaskDetailAttachmentsDetailList(
      {super.key, required this.attachments});

  final List<Attachment> attachments;

  @override
  Widget build(BuildContext context) {
    // Separate PDFs and images
    final List<Attachment> pdfAttachments =
        attachments.where((att) => att.type == 'pdf').toList();
    final List<Attachment> imageAttachments = attachments
        .where((att) =>
            att.type == 'jpg' || att.type == 'png' || att.type == 'image')
        .toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          leading: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: GestureDetector(
              onTap: () {
                GoRouter.of(context).pop();
              },
              child: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
                child: Icon(
                  Icons.arrow_back_ios_new,
                  size: 18.sp,
                  color: Theme.of(context).colorScheme.onTertiary,
                ),
              ),
            ),
          ),
          title: Text(
            'Attachments',
            style: Theme.of(context).textTheme.displayMedium,
          ),
          bottom: TabBar(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            dividerColor: kGreyNormal.withOpacity(0.3),
            tabs: const [
              Tab(text: 'Media'),
              Tab(text: 'Documents'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Images Section
            imageAttachments.isEmpty
                ? _buildEmptyMessage('No media available', context)
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 15),
                    child: GridView.builder(
                      itemCount: imageAttachments.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 5.w,
                        crossAxisSpacing: 5.w,
                      ),
                      itemBuilder: (context, index) {
                        final image = imageAttachments[index];
                        return GestureDetector(
                          onTap: () {
                            _openImageGallery(context, imageAttachments, index);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius10,
                              color: kgrey,
                              image: DecorationImage(
                                image: NetworkImage(image.attachment ?? ''),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ), // PDFs Section
            pdfAttachments.isEmpty
                ? _buildEmptyMessage('No documents available', context)
                : Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 15, vertical: 15),
                    child: GridView.builder(
                      itemCount: pdfAttachments.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 5.w,
                        crossAxisSpacing: 5.w,
                      ),
                      itemBuilder: (context, index) {
                        final pdf = pdfAttachments[index];
                        return GestureDetector(
                          onTap: () {
                            showPdf(context, pdf);
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: kBorderRadius15,
                              color: kblack,
                            ),
                            child: AbsorbPointer(
                              absorbing: true,
                              child: SfPdfViewer.network(
                                canShowScrollHead: false,
                                canShowPaginationDialog: false,
                                canShowPageLoadingIndicator: false,
                                enableDoubleTapZooming: false,
                                pdf.attachment ?? '',
                                currentSearchTextHighlightColor: kneon,
                                otherSearchTextHighlightColor: kneon,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  void showPdf(BuildContext context, Attachment pdf) {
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
            pdf.attachment ?? '',
            key: _pdfViewerKey,
          ),
        ),
      ),
    );
  }

  // Method to open PDF viewer

  // Method to open image gallery
  void _openImageGallery(
      BuildContext context, List<Attachment> images, int index) {
    GoRouter.of(context).pushNamed(
      Routes.slidablePhotoGallery, // Replace with actual route name
      extra: {
        'images': images.map((e) => e.attachment ?? '').toList(),
        'initial': index
      },
    );
  }

  // Widget for empty message
  Widget _buildEmptyMessage(String message, BuildContext context) {
    return Center(
      child: Text(
        message,
        style: Theme.of(context).textTheme.displaySmall,
      ),
    );
  }
}
