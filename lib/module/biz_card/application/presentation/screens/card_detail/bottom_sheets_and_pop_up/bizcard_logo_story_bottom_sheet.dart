import 'dart:io';

import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BizcardLogoStoryViewBottomSheet extends StatefulWidget {
  const BizcardLogoStoryViewBottomSheet(
      {super.key,
      this.image,
      this.logoNetworkImage,
      this.logoStory,
      this.compnayStory,
      this.myStory,
      this.profile,
      this.showMyStory = true});

  final File? image;
  final String? logoNetworkImage;
  final String? logoStory;
  final String? compnayStory;
  final String? myStory;
  final bool showMyStory;
  final String? profile;

  @override
  State<BizcardLogoStoryViewBottomSheet> createState() =>
      _BizcardLogoStoryViewBottomSheetState();
}

class _BizcardLogoStoryViewBottomSheetState
    extends State<BizcardLogoStoryViewBottomSheet>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  initState() {
    tabController = TabController(length: 3, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      // height: khieght,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            TabBar(
              indicatorPadding: const EdgeInsets.all(5),
              dividerColor: knill,
              indicatorSize: TabBarIndicatorSize.tab,
              controller: tabController,
              indicator: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                borderRadius: kBorderRadius20,
              ),
              tabAlignment: TabAlignment.start,
              isScrollable: true,
              tabs: [
                Tab(
                  child: Text(
                    'Logo Story',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
                Tab(
                  child: Text(
                    'Company Story',
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                ),
                if (widget.showMyStory)
                  Tab(
                    child: Text(
                      'About Me',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
              ],
            ),
            adjustHieght(khieght * .01),
            Expanded(
              child: TabBarView(
                controller: tabController,
                children: [
                  logoLogoStory(context),
                  storyBuilder(context, '', widget.compnayStory,
                      'Company Story not available'),
                  if (widget.showMyStory)
                    storyBuilder(context, '', widget.myStory,
                        'About Me not added', widget.profile),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget storyBuilder(
      BuildContext context, String headline, String? story, String errorMsg,
      [String? image]) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (image?.isNotEmpty ?? false)
            Align(
              child: SizedBox(
                width: kwidth * 0.65,
                child: InkWell(
                  onTap: () => GoRouter.of(context)
                      .pushNamed(Routes.slidablePhotoGallery, extra: {
                    'images': [image],
                    'initial': 0,
                    'memory': false,
                  }),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      height: 150.h,
                      decoration: BoxDecoration(
                          border: Border.all(width: 0.3),
                          borderRadius: kBorderRadius10),
                      width: double.infinity,
                      child: NetworkImageWithLoader(image ?? '', radius: 10),
                    ),
                  ),
                ),
              ),
            ),
          adjustHieght(khieght * .02),
          Text(
            headline,
            style: Theme.of(context).textTheme.displayMedium,
          ),
          adjustHieght(khieght * .01),
          Expanded(
            child: SingleChildScrollView(
              child: (story?.isNotEmpty ?? false)
                  ? Text(
                      (story?.isNotEmpty ?? false) ? story! : errorMsg,
                      style: Theme.of(context).textTheme.displaySmall,
                    )
                  : Column(
                      children: [
                        Image.asset(emptyNodata2),
                        Text(
                          errorMsg,
                          style: Theme.of(context).textTheme.displaySmall,
                        )
                      ],
                    ),
            ),
          ),
          kHeight40
        ],
      ),
    );
  }

  Widget logoLogoStory(BuildContext context) {
    return (widget.logoStory?.isEmpty ?? true) &&
            (widget.logoNetworkImage?.isEmpty ?? true)
        ? Column(
            children: [
              Image.asset(emptyNodata2),
              Text(
                'Logo Story not added',
                style: Theme.of(context).textTheme.displaySmall,
              )
            ],
          )
        : Column(
            children: [
              SizedBox(
                width: kwidth * 0.65,
                child: InkWell(
                  onTap: () => GoRouter.of(context)
                      .pushNamed(Routes.slidablePhotoGallery, extra: {
                    'images': [widget.logoNetworkImage ?? ''],
                    'initial': 0,
                    'memory': false,
                  }),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      height: 150.h,
                      decoration: BoxDecoration(
                          border: Border.all(width: 0.3),
                          borderRadius: kBorderRadius10),
                      width: double.infinity,
                      child: NetworkImageWithLoader(
                          widget.logoNetworkImage ?? '',
                          radius: 10),
                    ),
                  ),
                ),
              ),
              adjustHieght(khieght * .02),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      adjustHieght(khieght * .01),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Text(
                            widget.logoStory ?? '',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                      ),
                      kHeight40
                    ],
                  ),
                ),
              ),
            ],
          );
  }
}
