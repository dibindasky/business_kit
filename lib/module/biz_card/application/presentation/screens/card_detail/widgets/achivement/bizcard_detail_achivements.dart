import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/biz_card/application/controller/card/create_controller.dart';
import 'package:bizkit/module/biz_card/domain/model/cards/card_detail_model/achievement.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class BizCardDeatailAchivements extends StatefulWidget {
  const BizCardDeatailAchivements({super.key});

  @override
  State<BizCardDeatailAchivements> createState() =>
      _BizCardDeatailAchivementsState();
}

class _BizCardDeatailAchivementsState extends State<BizCardDeatailAchivements>
    with TickerProviderStateMixin {
  final eventController = TextEditingController();
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
  }

  List<Achievement> filterAchievements(List<Achievement> achievements) {
    if (eventController.text != 'All' &&
        eventController.text != 'Others' &&
        eventController.text != '') {
      return achievements
          .where((element) => element.event == eventController.text)
          .toList();
    } else if (eventController.text == 'Others') {
      return achievements
          .where((element) => !achivementEvents.contains(element.event))
          .toList();
    }
    return achievements;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            kHeight5,
            Row(
              children: [
                kWidth20,
                GestureDetector(
                  onTap: () {
                    GoRouter.of(context).pop();
                  },
                  child: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.onPrimary,
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      size: 15.sp,
                      color: Theme.of(context).scaffoldBackgroundColor,
                    ),
                  ),
                ),
                kWidth10,
                Expanded(
                  child: Text('Achievements',
                      style: Theme.of(context).textTheme.displayMedium),
                ),
                Container(
                  padding: const EdgeInsets.only(left: 10, right: 12),
                  height: 35,
                  decoration: BoxDecoration(
                    border: Border.all(color: kgrey),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomDropDown(
                    title: 'Event',
                    icon: Icons.sort,
                    items: const ['All', ...achivementEvents],
                    onTap: (value) {
                      eventController.text = value ?? '';
                      setState(() {});
                    },
                  ),
                ),
                kWidth20
              ],
            ),
            kHeight5,
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GetBuilder<CardController>(builder: (cardController) {
                  final personalAchivements = cardController.bizcardDetail.value
                          .personalDetails?.personalAchievements ??
                      [];
                  final bussinessAchievemets = cardController.bizcardDetail
                          .value.businessDetails?.businessAchievements ??
                      [];

                  return Column(
                    children: [
                      kHeight20,
                      Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            borderRadius: const BorderRadius.all(
                              Radius.circular(23),
                            ),
                          ),
                          child: TabBar(
                            indicatorPadding: const EdgeInsets.all(3),
                            dividerColor: Colors.transparent,
                            indicatorSize: TabBarIndicatorSize.tab,
                            controller: tabController,
                            indicator: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: kBorderRadius20,
                            ),
                            labelStyle: Theme.of(context).textTheme.bodySmall,
                            labelColor: kwhite,
                            tabs: [
                              Tab(
                                child: Text(
                                  'Personal',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                              Tab(
                                child: Text(
                                  'Company',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      kHeight10,
                      Expanded(
                        child: TabBarView(
                          controller: tabController,
                          children: [
                            _buildAchievementsList(context,
                                filterAchievements(personalAchivements)),
                            _buildAchievementsList(context,
                                filterAchievements(bussinessAchievemets)),
                          ],
                        ),
                      ),
                      kHeight20
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementsList(
      BuildContext context, List<Achievement> achievements) {
    return achievements.isEmpty
        ? Center(
            child: ErrorRefreshIndicator(
            onRefresh: () {},
            errorMessage: 'No achievements available yet!',
            image: emptyNodata2,
          ))
        : ListView.separated(
            separatorBuilder: (context, index) => adjustHieght(kwidth * .02),
            itemCount: achievements.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Card(
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 170,
                        width: double.infinity,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (context, imageIndex) {
                            final imageList = achievements[index].images ?? [];
                            return SizedBox(
                              height: 170.h,
                              width: imageList.length == 1 ? kwidth : 230.w,
                              child: Stack(
                                children: [
                                  imageList.isEmpty ||
                                          imageIndex >= imageList.length
                                      ? SizedBox(
                                          height: 170.h,
                                          width: imageList.length == 1
                                              ? kwidth
                                              : 230.w,
                                          child: Image.asset(
                                            bizcardBgImage,
                                            fit: BoxFit.fill,
                                          ),
                                        )
                                      : InkWell(
                                          onTap: () {
                                            GoRouter.of(context).pushNamed(
                                                Routes.slidablePhotoGallery,
                                                extra: {
                                                  'images': imageList,
                                                  'initial': imageIndex,
                                                  'memory': false,
                                                });
                                          },
                                          child: SizedBox(
                                            height: 170.h,
                                            width: imageList.length == 1
                                                ? kwidth
                                                : 230.w,
                                            child: NetworkImageWithLoader(
                                              imageList[imageIndex],
                                              fit: BoxFit.cover,
                                              radius: 10,
                                            ),
                                          ),
                                        ),
                                ],
                              ),
                            );
                          },
                          separatorBuilder: (context, index) => kWidth10,
                          itemCount: achievements[index].images?.isEmpty ?? true
                              ? 1
                              : achievements[index].images!.length,
                        ),
                      ),
                      kHeight5,
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text(
                          achievements[index].title ?? '',
                          overflow: TextOverflow.fade,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                      kHeight5,
                      Padding(
                        padding: const EdgeInsets.only(left: 5),
                        child: Text(
                          achievements[index].description ?? '',
                          overflow: TextOverflow.fade,
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(fontSize: 10),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
  }
}

class CustomDropDown extends StatefulWidget {
  const CustomDropDown({
    super.key,
    required this.title,
    required this.icon,
    this.showError = false,
    required this.items,
    required this.onTap,
  });
  final String title;
  final bool showError;
  final IconData icon;
  final List<String> items;
  final Function(String? value) onTap;

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  @override
  void initState() {
    title = widget.title;
    super.initState();
  }

  String title = '';
  @override
  Widget build(BuildContext context) {
    return DropdownButtonHideUnderline(
      child: DropdownButton(
        hint: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(title, style: Theme.of(context).textTheme.displaySmall),
          ],
        ),
        items: widget.items.map<DropdownMenuItem<String>>(
          (String value) {
            return DropdownMenuItem<String>(
              onTap: () => setState(() {
                title = value;
              }),
              value: value,
              child:
                  Text(value, style: Theme.of(context).textTheme.displaySmall),
            );
          },
        ).toList(),
        onChanged: widget.onTap,
      ),
    );
  }
}
