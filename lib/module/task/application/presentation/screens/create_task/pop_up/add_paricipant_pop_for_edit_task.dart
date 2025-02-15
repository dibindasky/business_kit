import 'dart:developer';

import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/model/userSearch/user_search_success_responce/user_search_success_responce.dart';
import 'package:bizkit/module/module_manager/application/controller/access/access_controller.dart';
import 'package:bizkit/module/module_manager/application/controller/internet_controller.dart';
import 'package:bizkit/module/task/application/controller/task/task_controller.dart';
import 'package:bizkit/module/task/application/presentation/widgets/task_textfrom_fireld.dart';
import 'package:bizkit/module/task/domain/model/task/get_task_responce/assigned_to_detail.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/refresh_indicator/refresh_custom.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

import '../../../../../domain/model/quick_task/quick_tasks_responce/assigned_to.dart';

class AddParticipentForTaskEditBottomSheet extends StatefulWidget {
  const AddParticipentForTaskEditBottomSheet({
    super.key,
  });

  @override
  State<AddParticipentForTaskEditBottomSheet> createState() =>
      _AddParticipentForTaskEditBottomSheetState();
}

class _AddParticipentForTaskEditBottomSheetState
    extends State<AddParticipentForTaskEditBottomSheet>
    with TickerProviderStateMixin {
  final taskController = Get.find<CreateTaskController>();
  final accessController = Get.find<AccessController>();
  final internetConnectinController = Get.find<InternetConnectionController>();
  late TabController tabController;
  @override
  void initState() {
    tabController = TabController(
        length: accessController.userRole.value == 'employee' ? 3 : 2,
        vsync: this,
        initialIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              kHeight20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Participants',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14)),
                  GestureDetector(
                    onTap: () {
                      taskController.searchController.clear();
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              kHeight10,
              TaskTextField(
                onChanged: (value) {
                  if (tabController.index == 0) {
                    taskController.recentlySearched(searchQuery: value);
                  } else if (tabController.index == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  }
                },
                controller: taskController.searchController,
                hintText: 'Find your Participant',
                showBorder: true,
                fillColor: knill,
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                ),
              ),
              adjustHieght(10.h),
              TabBar(
                overlayColor: WidgetStateColor.transparent,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: kGreyNormal,
                controller: tabController,
                indicatorWeight: 2,
                indicatorColor: Theme.of(context).colorScheme.primary,
                labelColor: Theme.of(context).colorScheme.onPrimary,
                onTap: (value) {
                  if (value == 0) {
                    taskController.recentlySearched(searchQuery: '');
                  } else if (value == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(tabController.index);
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(tabController.index);
                  }
                },
                tabs: [
                  Tab(
                    child: Text(
                      'Frequently used',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  Tab(
                    child: Text(
                      ' All ',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  if (accessController.userRole.value == 'employee')
                    Tab(
                      child: Text(
                        'Organization',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                ],
              ),
              adjustHieght(20.h),
              Expanded(
                  child: TabBarView(controller: tabController, children: [
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.recentlyUserSearchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (controller.recentlySearcheduserslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.recentlySearcheduserslist.length,
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          return Obx(() {
                            final user =
                                controller.recentlySearcheduserslist[index];
                            final isAlreadyAdded = controller
                                .participantsForEditTask
                                .any((participant) =>
                                    participant.userId == user.userId);
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: kblack,
                                  // radius: 20,
                                  child: NetworkImageWithLoader(
                                    user.photo ?? '',
                                    radius: 50,
                                    errorWidget: Image.asset(userProfileDummy),
                                  ),
                                ),
                                title: Text(
                                  user.name ?? 'No Name',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 13),
                                ),
                                subtitle: Text(
                                  maskEmail(user.email ?? ''),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 10),
                                ),
                                trailing: GestureDetector(
                                  onTap: () {
                                    if (isAlreadyAdded) {
                                      controller.participantsForEditTask
                                          .removeWhere((participant) =>
                                              participant.userId ==
                                              user.userId);
                                      controller.updateUserInRecentlySearched(
                                          user: user);
                                    } else {
                                      final participant = AssignedToDetail(
                                        name: user.name,
                                        userId: user.userId,
                                        isAccepted: 'pending',
                                      );

                                      controller.participantsForEditTask
                                          .add(participant);
                                      controller.addUserToRecentlySearched(
                                          user: user);
                                    }

                                    taskController.update(['searchUser']);
                                    log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                          (element) => element.name,
                                        ).join(
                                          ', ',
                                        )}');
                                    log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 5.w),
                                    decoration: BoxDecoration(
                                      color: isAlreadyAdded ? null : kneon,
                                      borderRadius: kBorderRadius5,
                                      border: Border.all(color: kneonDark),
                                    ),
                                    child: isAlreadyAdded
                                        ? Text(
                                            'Remove',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kneonDark),
                                          )
                                        : Text(
                                            'Add',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kwhite),
                                          ),
                                  ),
                                ),
                              ),
                            );
                          });
                        },
                      );
                    }
                  },
                ),
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.searchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (!internetConnectinController
                            .isConnectedToInternet.value &&
                        controller.userslist.isEmpty) {
                      return Column(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: 250.w,
                              child: InternetConnectionLostWidget(
                                onTap: () {
                                  taskController.userSearchfilterType.value =
                                      'all';
                                  taskController
                                      .searchUsers(tabController.index);
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    } else if (controller.userslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.userslist.length +
                            (taskController.searchLoadMoreLoading.value
                                ? 1
                                : 0),
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          if (index == taskController.userslist.length &&
                              taskController.searchLoadMoreLoading.value) {
                            return ShimmerLoaderSearchParticipants(
                              seprator: kHeight10,
                              itemCount: 1,
                              height: 50.h,
                              width: 200.w,
                            );
                          } else {
                            final user = controller.userslist[index];
                            final isAlreadyAdded = controller
                                .participantsForEditTask
                                .any((participant) =>
                                    participant.userId == user.userId);
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: kblack,
                                  // radius: 20,
                                  child: NetworkImageWithLoader(
                                    user.photo ?? '',
                                    radius: 50,
                                    errorWidget: Image.asset(userProfileDummy),
                                  ),
                                ),
                                title: Text(
                                  user.name ?? 'No Name',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 13),
                                ),
                                subtitle: Text(
                                  maskEmail(user.email ?? ''),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 10),
                                ),
                                trailing: GestureDetector(
                                  onTap: () {
                                    if (isAlreadyAdded) {
                                      controller.participantsForEditTask
                                          .removeWhere((participant) =>
                                              participant.userId ==
                                              user.userId);
                                      controller.updateUserInRecentlySearched(
                                          user: user);
                                    } else {
                                      final participant = AssignedToDetail(
                                        name: user.name,
                                        userId: user.userId,
                                        isAccepted: 'pending',
                                      );

                                      controller.participantsForEditTask
                                          .add(participant);
                                      controller.addUserToRecentlySearched(
                                          user: user);
                                    }

                                    taskController.update(['searchUser']);
                                    log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                          (element) => element.name,
                                        ).join(
                                          ', ',
                                        )}');
                                    log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 5.w),
                                    decoration: BoxDecoration(
                                      color: isAlreadyAdded ? null : kneon,
                                      borderRadius: kBorderRadius5,
                                      border: Border.all(color: kneonDark),
                                    ),
                                    child: isAlreadyAdded
                                        ? Text(
                                            'Remove',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kneonDark),
                                          )
                                        : Text(
                                            'Add',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kwhite),
                                          ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    }
                  },
                ),
                if (accessController.userRole.value == 'employee')
                  GetBuilder<CreateTaskController>(
                    id: 'searchUser',
                    builder: (controller) {
                      if (controller.organizationSearchLoading.value) {
                        return ShimmerLoaderSearchParticipants(
                            seprator: kHeight5,
                            itemCount: 5,
                            height: 50.h,
                            width: double.infinity);
                      } else if (!internetConnectinController
                              .isConnectedToInternet.value &&
                          controller.organizationUserslist.isEmpty) {
                        return Column(
                          children: [
                            Expanded(
                              child: SizedBox(
                                width: 250.w,
                                child: InternetConnectionLostWidget(
                                  onTap: () {
                                    taskController.userSearchfilterType.value =
                                        'organization';
                                    taskController
                                        .searchUsers(tabController.index);
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      } else if (controller.organizationUserslist.isEmpty) {
                        return Center(
                            child: Text(
                          'No participants found.',
                          style: Theme.of(context).textTheme.displaySmall,
                        ));
                      } else {
                        return ListView.separated(
                          controller:
                              controller.organizationSearchScrollController,
                          itemCount: controller.organizationUserslist.length +
                              (taskController
                                      .organizationSearchLoadMoreLoading.value
                                  ? 1
                                  : 0),
                          separatorBuilder: (context, index) => Divider(
                            endIndent: 30.w,
                            indent: 50.w,
                            height: 0,
                            color: kgrey,
                            thickness: 0,
                          ),
                          itemBuilder: (context, index) {
                            if (index ==
                                    taskController
                                        .organizationUserslist.length &&
                                taskController
                                    .organizationSearchLoadMoreLoading.value) {
                              return ShimmerLoaderSearchParticipants(
                                seprator: kHeight10,
                                itemCount: 1,
                                height: 50.h,
                                width: 200.w,
                              );
                            } else {
                              final user =
                                  controller.organizationUserslist[index];
                              final isAlreadyAdded = controller
                                  .participantsForEditTask
                                  .any((participant) =>
                                      participant.userId == user.userId);
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: kblack,
                                    // radius: 20,
                                    child: NetworkImageWithLoader(
                                      user.photo ?? '',
                                      radius: 50,
                                      errorWidget:
                                          Image.asset(userProfileDummy),
                                    ),
                                  ),
                                  title: Text(
                                    user.name ?? 'No Name',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 13),
                                  ),
                                  subtitle: Text(
                                    maskEmail(user.email ?? ''),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 10),
                                  ),
                                  trailing: GestureDetector(
                                    onTap: () {
                                      if (isAlreadyAdded) {
                                        controller.participantsForEditTask
                                            .removeWhere((participant) =>
                                                participant.userId ==
                                                user.userId);
                                        controller.updateUserInRecentlySearched(
                                            user: user);
                                      } else {
                                        final participant = AssignedToDetail(
                                          name: user.name,
                                          userId: user.userId,
                                          isAccepted: 'pending',
                                        );

                                        controller.participantsForEditTask
                                            .add(participant);
                                        controller.addUserToRecentlySearched(
                                            user: user);
                                      }

                                      taskController.update(['searchUser']);
                                      log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                            (element) => element.name,
                                          ).join(
                                            ', ',
                                          )}');
                                      log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 5.w),
                                      decoration: BoxDecoration(
                                        color: isAlreadyAdded ? null : kneon,
                                        borderRadius: kBorderRadius5,
                                        border: Border.all(color: kneonDark),
                                      ),
                                      child: isAlreadyAdded
                                          ? Text(
                                              'Remove',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kneonDark),
                                            )
                                          : Text(
                                              'Add',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kwhite),
                                            ),
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                        );
                      }
                    },
                  ),
              ])),
            ],
          ),
        ),
        Positioned(
          bottom: 10.h,
          left: 20.w,
          right: 20.w,
          child: Obx(() {
            if (taskController.participantsForEditTask.isNotEmpty) {
              return FadeInUp(
                animate: true,
                child: EventButton(
                  text: 'Done',
                  onTap: () {
                    taskController.searchController.clear();
                    GoRouter.of(context).pop();
                  },
                  textColr: kwhite,
                  color: neonNewLinearGradient,
                  borderRadius: 10,
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 13.sp),
                  width: 300.w,
                ),
              );
            } else {
              return kempty;
            }
          }),
        ),
      ],
    );
  }
}

class AddParticipentForQuickTaskEditBottomSheet extends StatefulWidget {
  const AddParticipentForQuickTaskEditBottomSheet({
    super.key,
  });

  @override
  State<AddParticipentForQuickTaskEditBottomSheet> createState() =>
      _AddParticipentForQuickTaskEditBottomSheetState();
}

class _AddParticipentForQuickTaskEditBottomSheetState
    extends State<AddParticipentForQuickTaskEditBottomSheet>
    with TickerProviderStateMixin {
  final taskController = Get.find<CreateTaskController>();

  final accessController = Get.find<AccessController>();
  final internetConnectinController = Get.find<InternetConnectionController>();
  late TabController tabController;

  @override
  void initState() {
    tabController = TabController(
        length: accessController.userRole.value == 'employee' ? 3 : 2,
        vsync: this,
        initialIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();

    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              kHeight20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Participants',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14)),
                  GestureDetector(
                    onTap: () {
                      taskController.searchController.clear();
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              kHeight10,
              TaskTextField(
                onChanged: (value) {
                  if (tabController.index == 0) {
                    taskController.recentlySearched(searchQuery: value);
                  } else if (tabController.index == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  }
                },
                controller: taskController.searchController,
                hintText: 'Find your Participant',
                showBorder: true,
                fillColor: knill,
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                ),
              ),
              adjustHieght(10.h),
              TabBar(
                overlayColor: WidgetStateColor.transparent,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: kGreyNormal,
                controller: tabController,
                indicatorWeight: 2,
                indicatorColor: Theme.of(context).colorScheme.primary,
                labelColor: Theme.of(context).colorScheme.onPrimary,
                onTap: (value) {
                  if (value == 0) {
                    taskController.recentlySearched(searchQuery: '');
                  } else if (value == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(tabController.index);
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(tabController.index);
                  }
                },
                tabs: [
                  Tab(
                    child: Text(
                      'Frequently used',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  Tab(
                    child: Text(
                      ' All ',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  if (accessController.userRole.value == 'employee')
                    Tab(
                      child: Text(
                        'organization',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                ],
              ),
              adjustHieght(20.h),
              Expanded(
                  child: TabBarView(controller: tabController, children: [
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.recentlyUserSearchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (controller.recentlySearcheduserslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.recentlySearcheduserslist.length,
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          final user =
                              controller.recentlySearcheduserslist[index];
                          final isAlreadyAdded = controller
                              .participantsForEditQuickTask
                              .any((participant) =>
                                  participant.userId == user.userId);
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ListTile(
                              leading: CircleAvatar(
                                backgroundColor: kblack,
                                // radius: 20,
                                child: NetworkImageWithLoader(
                                  user.photo ?? '',
                                  radius: 50,
                                  errorWidget: Image.asset(userProfileDummy),
                                ),
                              ),
                              title: Text(
                                user.name ?? 'No Name',
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontSize: 13),
                              ),
                              subtitle: Text(
                                maskEmail(user.email ?? ''),
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(fontSize: 10),
                              ),
                              trailing: GestureDetector(
                                onTap: () {
                                  if (isAlreadyAdded) {
                                    controller.participantsForEditQuickTask
                                        .removeWhere((participant) =>
                                            participant.userId == user.userId);
                                    controller.updateUserInRecentlySearched(
                                        user: user);
                                  } else {
                                    final participant =
                                        QuickTaskAssignedToResponce(
                                      name: user.name,
                                      userId: user.userId,
                                    );

                                    controller.participantsForEditQuickTask
                                        .add(participant);
                                    controller.addUserToRecentlySearched(
                                        user: user);
                                  }

                                  taskController.update(['searchUser']);
                                  log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                        (element) => element.name,
                                      ).join(
                                        ', ',
                                      )}');
                                  log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 15.w, vertical: 5.w),
                                  decoration: BoxDecoration(
                                    color: isAlreadyAdded ? null : kneon,
                                    borderRadius: kBorderRadius5,
                                    border: Border.all(color: kneonDark),
                                  ),
                                  child: isAlreadyAdded
                                      ? Text(
                                          'Remove',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(color: kneonDark),
                                        )
                                      : Text(
                                          'Add',
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(color: kwhite),
                                        ),
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }
                  },
                ),
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.searchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (!internetConnectinController
                            .isConnectedToInternet.value &&
                        controller.userslist.isEmpty) {
                      return Column(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: 250.w,
                              child: InternetConnectionLostWidget(
                                onTap: () {
                                  taskController.userSearchfilterType.value =
                                      'all';
                                  taskController
                                      .searchUsers(tabController.index);
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    } else if (controller.userslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.userslist.length +
                            (taskController.searchLoadMoreLoading.value
                                ? 1
                                : 0),
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          if (index == taskController.userslist.length &&
                              taskController.searchLoadMoreLoading.value) {
                            return ShimmerLoaderSearchParticipants(
                              seprator: kHeight10,
                              itemCount: 1,
                              height: 50.h,
                              width: 200.w,
                            );
                          } else {
                            final user = controller.userslist[index];
                            final isAlreadyAdded = controller
                                .participantsForEditQuickTask
                                .any((participant) =>
                                    participant.userId == user.userId);
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: kblack,
                                  // radius: 20,
                                  child: NetworkImageWithLoader(
                                    user.photo ?? '',
                                    radius: 50,
                                    errorWidget: Image.asset(userProfileDummy),
                                  ),
                                ),
                                title: Text(
                                  user.name ?? 'No Name',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 13),
                                ),
                                subtitle: Text(
                                  maskEmail(user.email ?? ''),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 10),
                                ),
                                trailing: GestureDetector(
                                  onTap: () {
                                    if (isAlreadyAdded) {
                                      controller.participantsForEditQuickTask
                                          .removeWhere((participant) =>
                                              participant.userId ==
                                              user.userId);
                                      controller.updateUserInRecentlySearched(
                                          user: user);
                                    } else {
                                      final participant =
                                          QuickTaskAssignedToResponce(
                                        name: user.name,
                                        userId: user.userId,
                                      );

                                      controller.participantsForEditQuickTask
                                          .add(participant);
                                      controller.addUserToRecentlySearched(
                                          user: user);
                                    }

                                    taskController.update(['searchUser']);
                                    log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                          (element) => element.name,
                                        ).join(
                                          ', ',
                                        )}');
                                    log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 5.w),
                                    decoration: BoxDecoration(
                                      color: isAlreadyAdded ? null : kneon,
                                      borderRadius: kBorderRadius5,
                                      border: Border.all(color: kneonDark),
                                    ),
                                    child: isAlreadyAdded
                                        ? Text(
                                            'Remove',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kneonDark),
                                          )
                                        : Text(
                                            'Add',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kwhite),
                                          ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    }
                  },
                ),
                if (accessController.userRole.value == 'employee')
                  GetBuilder<CreateTaskController>(
                    id: 'searchUser',
                    builder: (controller) {
                      if (controller.organizationSearchLoading.value) {
                        return ShimmerLoaderSearchParticipants(
                            seprator: kHeight5,
                            itemCount: 5,
                            height: 50.h,
                            width: double.infinity);
                      } else if (!internetConnectinController
                              .isConnectedToInternet.value &&
                          controller.organizationUserslist.isEmpty) {
                        return Column(
                          children: [
                            Expanded(
                              child: SizedBox(
                                width: 250.w,
                                child: InternetConnectionLostWidget(
                                  onTap: () {
                                    taskController.userSearchfilterType.value =
                                        'organization';
                                    taskController
                                        .searchUsers(tabController.index);
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      } else if (controller.organizationUserslist.isEmpty) {
                        return Center(
                            child: Text(
                          'No participants found.',
                          style: Theme.of(context).textTheme.displaySmall,
                        ));
                      } else {
                        return ListView.separated(
                          controller:
                              controller.organizationSearchScrollController,
                          itemCount: controller.organizationUserslist.length +
                              (taskController
                                      .organizationSearchLoadMoreLoading.value
                                  ? 1
                                  : 0),
                          separatorBuilder: (context, index) => Divider(
                            endIndent: 30.w,
                            indent: 50.w,
                            height: 0,
                            color: kgrey,
                            thickness: 0,
                          ),
                          itemBuilder: (context, index) {
                            if (index ==
                                    taskController
                                        .organizationUserslist.length &&
                                taskController
                                    .organizationSearchLoadMoreLoading.value) {
                              return ShimmerLoaderSearchParticipants(
                                seprator: kHeight10,
                                itemCount: 1,
                                height: 50.h,
                                width: 200.w,
                              );
                            } else {
                              final user =
                                  controller.organizationUserslist[index];
                              final isAlreadyAdded = controller
                                  .participantsForEditQuickTask
                                  .any((participant) =>
                                      participant.userId == user.userId);
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: kblack,
                                    // radius: 20,
                                    child: NetworkImageWithLoader(
                                      user.photo ?? '',
                                      radius: 50,
                                      errorWidget:
                                          Image.asset(userProfileDummy),
                                    ),
                                  ),
                                  title: Text(
                                    user.name ?? 'No Name',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 13),
                                  ),
                                  subtitle: Text(
                                    maskEmail(user.email ?? ''),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 10),
                                  ),
                                  trailing: GestureDetector(
                                    onTap: () {
                                      if (isAlreadyAdded) {
                                        controller.participantsForEditQuickTask
                                            .removeWhere((participant) =>
                                                participant.userId ==
                                                user.userId);
                                        controller.updateUserInRecentlySearched(
                                            user: user);
                                      } else {
                                        final participant =
                                            QuickTaskAssignedToResponce(
                                          name: user.name,
                                          userId: user.userId,
                                        );

                                        controller.participantsForEditQuickTask
                                            .add(participant);
                                        controller.addUserToRecentlySearched(
                                            user: user);
                                      }

                                      taskController.update(['searchUser']);
                                      log('controller.participants for edit  ${taskController.participantsForEditTask.map(
                                            (element) => element.name,
                                          ).join(
                                            ', ',
                                          )}');
                                      log('Participants for edit: ${taskController.participantsForEditTask.map((e) => e.userId).join(', ')}');
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 5.w),
                                      decoration: BoxDecoration(
                                        color: isAlreadyAdded ? null : kneon,
                                        borderRadius: kBorderRadius5,
                                        border: Border.all(color: kneonDark),
                                      ),
                                      child: isAlreadyAdded
                                          ? Text(
                                              'Remove',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kneonDark),
                                            )
                                          : Text(
                                              'Add',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kwhite),
                                            ),
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                        );
                      }
                    },
                  ),
              ])),
            ],
          ),
        ),
        Positioned(
          bottom: 10.h,
          left: 20.w,
          right: 20.w,
          child: Obx(() {
            if (taskController.participantsForEditQuickTask.isNotEmpty) {
              return FadeInUp(
                animate: true,
                child: EventButton(
                  text: 'Done',
                  onTap: () {
                    taskController.searchController.clear();
                    GoRouter.of(context).pop();
                  },
                  textColr: kwhite,
                  color: neonNewLinearGradient,
                  borderRadius: 10,
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 13.sp),
                  width: 300.w,
                ),
              );
            } else {
              return kempty;
            }
          }),
        ),
      ],
    );
  }
}

class AddParticipentsBottomSheet extends StatefulWidget {
  const AddParticipentsBottomSheet({
    super.key,
  });

  @override
  State<AddParticipentsBottomSheet> createState() =>
      _AddParticipentsBottomSheetState();
}

class _AddParticipentsBottomSheetState extends State<AddParticipentsBottomSheet>
    with TickerProviderStateMixin {
  final taskController = Get.find<CreateTaskController>();
  final accessController = Get.find<AccessController>();
  final internetConnectinController = Get.find<InternetConnectionController>();
  late TabController tabController;
  @override
  void initState() {
    tabController = TabController(
        length: accessController.userRole.value == 'employee' ? 3 : 2,
        vsync: this,
        initialIndex: 0);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final taskController = Get.find<CreateTaskController>();
    return Stack(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              kHeight20,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Participants',
                      style: Theme.of(context)
                          .textTheme
                          .displaySmall
                          ?.copyWith(fontSize: 14)),
                  GestureDetector(
                    onTap: () {
                      taskController.searchController.clear();
                      GoRouter.of(context).pop();
                    },
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: kblack,
                      child: Icon(
                        Icons.close,
                        color: kwhite,
                        size: 17,
                      ),
                    ),
                  )
                ],
              ),
              kHeight10,
              TaskTextField(
                onChanged: (value) {
                  if (tabController.index == 0) {
                    taskController.recentlySearched(searchQuery: value);
                  } else if (tabController.index == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(
                      tabController.index,
                    );
                  }
                },
                controller: taskController.searchController,
                hintText: 'Find your Participant',
                showBorder: true,
                fillColor: knill,
                suffixIcon: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.search),
                ),
              ),
              adjustHieght(10.h),
              TabBar(
                overlayColor: WidgetStateColor.transparent,
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                dividerColor: kGreyNormal,
                controller: tabController,
                indicatorWeight: 2,
                indicatorColor: Theme.of(context).colorScheme.primary,
                labelColor: Theme.of(context).colorScheme.onPrimary,
                onTap: (value) {
                  if (value == 0) {
                    taskController.recentlySearched(searchQuery: '');
                  } else if (value == 1) {
                    taskController.userSearchfilterType.value = 'all';
                    taskController.searchUsers(tabController.index);
                  } else {
                    taskController.userSearchfilterType.value = 'organization';
                    taskController.searchUsers(tabController.index);
                  }
                },
                tabs: [
                  Tab(
                    child: Text(
                      'Frequently used',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  Tab(
                    child: Text(
                      ' All ',
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                  if (accessController.userRole.value == 'employee')
                    Tab(
                      child: Text(
                        'Organization',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                    ),
                ],
              ),
              adjustHieght(20.h),
              Expanded(
                  child: TabBarView(controller: tabController, children: [
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.recentlyUserSearchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (controller.recentlySearcheduserslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.recentlySearcheduserslist.length,
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          final user =
                              controller.recentlySearcheduserslist[index];
                          final isParticipant = controller.taskParticipants.any(
                              (participant) =>
                                  participant.userId == user.userId);
                          final isAddedNotAccepted = isParticipant ||
                              controller.participantsNotAccepetYet.any(
                                  (participant) =>
                                      participant.userId == user.userId);
                          final isAlreadyAdded = isAddedNotAccepted ||
                              controller.addParticipantsList.any(
                                  (participant) =>
                                      participant.userId == user.userId);
                          return _serachUserTile(user, context, isAddedNotAccepted, isParticipant, isAlreadyAdded, controller, taskController);
                        },
                      );
                    }
                  },
                ),
                GetBuilder<CreateTaskController>(
                  id: 'searchUser',
                  builder: (controller) {
                    if (controller.searchLoading.value) {
                      return ShimmerLoaderSearchParticipants(
                          seprator: kHeight5,
                          itemCount: 5,
                          height: 50.h,
                          width: double.infinity);
                    } else if (!internetConnectinController
                            .isConnectedToInternet.value &&
                        controller.userslist.isEmpty) {
                      return Column(
                        children: [
                          Expanded(
                            child: SizedBox(
                              width: 250.w,
                              child: InternetConnectionLostWidget(
                                onTap: () {
                                  taskController.userSearchfilterType.value =
                                      'all';
                                  taskController
                                      .searchUsers(tabController.index);
                                },
                              ),
                            ),
                          ),
                        ],
                      );
                    } else if (controller.userslist.isEmpty) {
                      return Center(
                          child: Text(
                        'No participants found.',
                        style: Theme.of(context).textTheme.displaySmall,
                      ));
                    } else {
                      return ListView.separated(
                        controller: controller.searchScrollController,
                        itemCount: controller.userslist.length +
                            (taskController.searchLoadMoreLoading.value
                                ? 1
                                : 0),
                        separatorBuilder: (context, index) => Divider(
                          endIndent: 30.w,
                          indent: 50.w,
                          height: 0,
                          color: kgrey,
                          thickness: 0,
                        ),
                        itemBuilder: (context, index) {
                          if (index == taskController.userslist.length &&
                              taskController.searchLoadMoreLoading.value) {
                            return ShimmerLoaderSearchParticipants(
                              seprator: kHeight10,
                              itemCount: 1,
                              height: 50.h,
                              width: 200.w,
                            );
                          } else {
                            final user = controller.userslist[index];
                            final isParticipant = controller.taskParticipants
                                .any((participant) =>
                                    participant.userId == user.userId);
                            final isAddedNotAccepted = isParticipant ||
                                controller.participantsNotAccepetYet.any(
                                    (participant) =>
                                        participant.userId == user.userId);
                            final isAlreadyAdded = isAddedNotAccepted ||
                                controller.addParticipantsList.any(
                                    (participant) =>
                                        participant.userId == user.userId);
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: kblack,
                                  // radius: 20,
                                  child: NetworkImageWithLoader(
                                    user.photo ?? '',
                                    radius: 50,
                                    errorWidget: Image.asset(userProfileDummy),
                                  ),
                                ),
                                title: Text(
                                  user.name ?? 'No Name',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 13),
                                ),
                                subtitle: Text(
                                  maskEmail(user.email ?? ''),
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(fontSize: 10),
                                ),
                                trailing: GestureDetector(
                                  onTap: () {
                                    if (isAddedNotAccepted || isParticipant) {
                                      return;
                                    }
                                    if (isAlreadyAdded) {
                                      controller.addParticipantsList
                                          .removeWhere((participant) =>
                                              participant.userId ==
                                              user.userId);
                                      controller.updateUserInRecentlySearched(
                                          user: user);
                                    } else {
                                      final participant = AssignedToDetail(
                                        name: user.name,
                                        userId: user.userId,
                                        isAccepted: 'pending',
                                      );

                                      controller.addParticipantsList
                                          .add(participant);
                                      controller.addUserToRecentlySearched(
                                          user: user);
                                    }

                                    taskController.update(['searchUser']);
                                    log('controller.participants for edit  ${taskController.addParticipantsList.map(
                                          (element) => element.name,
                                        ).join(
                                          ', ',
                                        )}');
                                    log('Participants for edit: ${taskController.addParticipantsList.map((e) => e.userId).join(', ')}');
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 5.w),
                                    decoration: BoxDecoration(
                                      color: isAlreadyAdded ? null : kneon,
                                      borderRadius: kBorderRadius5,
                                      border: Border.all(color: kneonDark),
                                    ),
                                    child: isAlreadyAdded
                                        ? Text(
                                            isParticipant
                                                ? 'Participant'
                                                : isAddedNotAccepted
                                                    ? 'Pending'
                                                    : 'Remove',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kneonDark),
                                          )
                                        : Text(
                                            'Add',
                                            style: Theme.of(context)
                                                .textTheme
                                                .displaySmall
                                                ?.copyWith(color: kwhite),
                                          ),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      );
                    }
                  },
                ),
                if (accessController.userRole.value == 'employee')
                  GetBuilder<CreateTaskController>(
                    id: 'searchUser',
                    builder: (controller) {
                      if (controller.organizationSearchLoading.value) {
                        return ShimmerLoaderSearchParticipants(
                            seprator: kHeight5,
                            itemCount: 5,
                            height: 50.h,
                            width: double.infinity);
                      } else if (!internetConnectinController
                              .isConnectedToInternet.value &&
                          controller.organizationUserslist.isEmpty) {
                        return Column(
                          children: [
                            Expanded(
                              child: SizedBox(
                                width: 250.w,
                                child: InternetConnectionLostWidget(
                                  onTap: () {
                                    taskController.userSearchfilterType.value =
                                        'organization';
                                    taskController
                                        .searchUsers(tabController.index);
                                  },
                                ),
                              ),
                            ),
                          ],
                        );
                      } else if (controller.organizationUserslist.isEmpty) {
                        return Center(
                            child: Text(
                          'No participants found.',
                          style: Theme.of(context).textTheme.displaySmall,
                        ));
                      } else {
                        return ListView.separated(
                          controller:
                              controller.organizationSearchScrollController,
                          itemCount: controller.organizationUserslist.length +
                              (taskController
                                      .organizationSearchLoadMoreLoading.value
                                  ? 1
                                  : 0),
                          separatorBuilder: (context, index) => Divider(
                            endIndent: 30.w,
                            indent: 50.w,
                            height: 0,
                            color: kgrey,
                            thickness: 0,
                          ),
                          itemBuilder: (context, index) {
                            if (index ==
                                    taskController
                                        .organizationUserslist.length &&
                                taskController
                                    .organizationSearchLoadMoreLoading.value) {
                              return ShimmerLoaderSearchParticipants(
                                seprator: kHeight10,
                                itemCount: 1,
                                height: 50.h,
                                width: 200.w,
                              );
                            } else {
                              final user =
                                  controller.organizationUserslist[index];
                              final isParticipant = controller.taskParticipants
                                  .any((participant) =>
                                      participant.userId == user.userId);
                              final isAddedNotAccepted = isParticipant ||
                                  controller.participantsNotAccepetYet.any(
                                      (participant) =>
                                          participant.userId == user.userId);
                              final isAlreadyAdded = isAddedNotAccepted ||
                                  controller.addParticipantsList.any(
                                      (participant) =>
                                          participant.userId == user.userId);
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor: kblack,
                                    // radius: 20,
                                    child: NetworkImageWithLoader(
                                      user.photo ?? '',
                                      radius: 50,
                                      errorWidget:
                                          Image.asset(userProfileDummy),
                                    ),
                                  ),
                                  title: Text(
                                    user.name ?? 'No Name',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 13),
                                  ),
                                  subtitle: Text(
                                    maskEmail(user.email ?? ''),
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 10),
                                  ),
                                  trailing: GestureDetector(
                                    onTap: () {
                                      if (isAddedNotAccepted || isParticipant) {
                                        return;
                                      }
                                      if (isAlreadyAdded) {
                                        controller.addParticipantsList
                                            .removeWhere((participant) =>
                                                participant.userId ==
                                                user.userId);
                                        controller.updateUserInRecentlySearched(
                                            user: user);
                                      } else {
                                        final participant = AssignedToDetail(
                                          name: user.name,
                                          userId: user.userId,
                                          isAccepted: 'pending',
                                        );

                                        controller.addParticipantsList
                                            .add(participant);
                                        controller.addUserToRecentlySearched(
                                            user: user);
                                      }

                                      taskController.update(['searchUser']);
                                      log('controller.participants for edit  ${taskController.addParticipantsList.map(
                                            (element) => element.name,
                                          ).join(
                                            ', ',
                                          )}');
                                      log('Participants for edit: ${taskController.addParticipantsList.map((e) => e.userId).join(', ')}');
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 15.w, vertical: 5.w),
                                      decoration: BoxDecoration(
                                        color: isAlreadyAdded ? null : kneon,
                                        borderRadius: kBorderRadius5,
                                        border: Border.all(color: kneonDark),
                                      ),
                                      child: isAlreadyAdded
                                          ? Text(
                                              isParticipant
                                                  ? 'Participant'
                                                  : isAddedNotAccepted
                                                      ? 'Pending'
                                                      : 'Remove',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kneonDark),
                                            )
                                          : Text(
                                              'Add',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall
                                                  ?.copyWith(color: kwhite),
                                            ),
                                    ),
                                  ),
                                ),
                              );
                            }
                          },
                        );
                      }
                    },
                  ),
              ])),
              Obx(() => taskController.addParticipantsList.isNotEmpty
                  ? adjustHieght(50.h)
                  : kempty)
            ],
          ),
        ),
        Positioned(
          bottom: 10.h,
          left: 20.w,
          right: 20.w,
          child: Obx(() {
            if (taskController.addParticipantsList.isNotEmpty) {
              return FadeInUp(
                animate: true,
                child: EventButton(
                  text: 'Done',
                  onTap: () {
                    taskController.searchController.clear();
                    GoRouter.of(context).pop();
                  },
                  textColr: kwhite,
                  color: neonNewLinearGradient,
                  borderRadius: 10,
                  textStyle: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(fontSize: 13.sp),
                  width: 300.w,
                ),
              );
            } else {
              return kempty;
            }
          }),
        ),
      ],
    );
  }

  Padding _serachUserTile(UserSearchSuccessResponce user, BuildContext context, bool isAddedNotAccepted, bool isParticipant, bool isAlreadyAdded, CreateTaskController controller, CreateTaskController taskController) {
    return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: kblack,
                              // radius: 20,
                              child: NetworkImageWithLoader(
                                user.photo ?? '',
                                radius: 50,
                                errorWidget: Image.asset(userProfileDummy),
                              ),
                            ),
                            title: Text(
                              user.name ?? 'No Name',
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 13),
                            ),
                            subtitle: Text(
                              maskEmail(user.email ?? ''),
                              style: Theme.of(context)
                                  .textTheme
                                  .displaySmall
                                  ?.copyWith(fontSize: 10),
                            ),
                            trailing: GestureDetector(
                              onTap: () {
                                if (isAddedNotAccepted || isParticipant) {
                                  return;
                                }
                                if (isAlreadyAdded) {
                                  controller.addParticipantsList.removeWhere(
                                      (participant) =>
                                          participant.userId == user.userId);
                                  controller.updateUserInRecentlySearched(
                                      user: user);
                                } else {
                                  final participant = AssignedToDetail(
                                    name: user.name,
                                    userId: user.userId,
                                    isAccepted: 'pending',
                                  );

                                  controller.addParticipantsList
                                      .add(participant);
                                  controller.addUserToRecentlySearched(
                                      user: user);
                                }

                                taskController.update(['searchUser']);
                                log('controller.participants for edit  ${taskController.addParticipantsList.map(
                                      (element) => element.name,
                                    ).join(
                                      ', ',
                                    )}');
                                log('Participants for edit: ${taskController.addParticipantsList.map((e) => e.userId).join(', ')}');
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 15.w, vertical: 5.w),
                                decoration: BoxDecoration(
                                  color: isAlreadyAdded ? null : kneon,
                                  borderRadius: kBorderRadius5,
                                  border: Border.all(color: kneonDark),
                                ),
                                child: isAlreadyAdded
                                    ? Text(
                                        isParticipant
                                            ? 'Participant'
                                            : isAddedNotAccepted
                                                ? 'Pending'
                                                : 'Remove',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: kneonDark),
                                      )
                                    : Text(
                                        'Add',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(color: kwhite),
                                      ),
                              ),
                            ),
                          ),
                        );
  }
}
