import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/card_detail_model/card_detail_model.dart';
import 'package:bizkit/utils/animations/pageview_animated_builder.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BizCardConnectionDetail extends StatefulWidget {
  const BizCardConnectionDetail({super.key, this.cardDetailModel});
  final CardDetailModel? cardDetailModel;

  @override
  State<BizCardConnectionDetail> createState() =>
      _BizCardConnectionDetailState();
}

class _BizCardConnectionDetailState extends State<BizCardConnectionDetail> {
  late PageController pageController;
  int currentIndex = 0;
  double pageValue = 0.0;

  @override
  initState() {
    super.initState();
    pageController = PageController(
      viewportFraction: 0.8,
    )..addListener(() {
        setState(() {
          pageValue = pageController.page!;
        });
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header Section
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => GoRouter.of(context).pop(),
                      child: CircleAvatar(
                        backgroundColor:
                            Theme.of(context).colorScheme.onPrimary,
                        child: Icon(
                          Icons.arrow_back_ios_new,
                          size: 15.sp,
                          color: Theme.of(context).scaffoldBackgroundColor,
                        ),
                      ),
                    ),
                    kWidth10,
                    Text(
                      'Connection Details',
                      style: Theme.of(context).textTheme.displayMedium,
                    ),
                  ],
                ),
              ),

              // Image Carousel Section
              SizedBox(
                height: 220.h,
                child: PagviewAnimateBuilder(
                  pageController: pageController,
                  pageValue: pageValue,
                  pageCount: widget.cardDetailModel?.selfie?.length ?? 0,
                  onpageCallBack: (index) {
                    setState(() {
                      currentIndex = index;
                    });
                  },
                  child: (index, context) {
                    return Card(
                      elevation: 1,
                      child: InkWell(
                        onTap: () {
                          GoRouter.of(context)
                              .pushNamed(Routes.slidablePhotoGallery, extra: {
                            'images': widget.cardDetailModel?.selfie ?? [],
                            'initial': index,
                            'memory': false,
                          });
                        },
                        child: NetworkImageWithLoader(
                          fit: BoxFit.cover,
                          widget.cardDetailModel?.selfie?[index] ?? '',
                        ),
                      ),
                    );
                  },
                ),
              ),
              adjustHieght(10.h),
              // Details Section
              Padding(
                padding: EdgeInsets.all(20.w),
                child: Container(
                  decoration: BoxDecoration(
                    // color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: kGreyNormal.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      _buildDetailItem(
                        context: context,
                        icon: Icons.category_outlined,
                        title: 'Category',
                        value: widget.cardDetailModel?.category ?? '',
                      ),
                      _buildDivider(),
                      _buildDetailItem(
                        context: context,
                        icon: Icons.event_outlined,
                        title: 'Occasion',
                        value: widget.cardDetailModel?.occasion ?? '',
                      ),
                      _buildDivider(),
                      _buildDetailItem(
                        context: context,
                        icon: Icons.location_on_outlined,
                        title: 'Location',
                        value: widget.cardDetailModel?.location ?? '',
                      ),
                      _buildDivider(),
                      _buildDetailItem(
                        context: context,
                        icon: Icons.notes_outlined,
                        title: 'Notes',
                        value: widget.cardDetailModel?.notes ?? '',
                        isLastItem: true,
                      ),
                    ],
                  ),
                ),
              ),

              // Edit Button
              Padding(
                padding: EdgeInsets.only(bottom: 30.h),
                child: EventButton(
                  text: 'Edit Connection Details',
                  onTap: () {
                    GoRouter.of(context).push(
                      Routes.connectionDetailFilling,
                      extra: {
                        'cardDetailModel': widget.cardDetailModel,
                        'fromPopup': true
                      },
                    );
                  },
                  showGradiant: false,
                  width: kwidth * 0.7,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String value,
    bool isLastItem = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 15.h,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              size: 20,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
          SizedBox(width: 15.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        color: kGreyNormal,
                        fontSize: 12.sp,
                      ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Divider(
        color: Colors.grey.withOpacity(0.2),
        height: 1,
      ),
    );
  }
}
