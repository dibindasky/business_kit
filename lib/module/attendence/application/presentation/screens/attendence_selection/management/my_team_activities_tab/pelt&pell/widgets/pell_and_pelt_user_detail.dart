import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/images/network_image_with_loader.dart';
import 'package:bizkit/utils/shimmer/shimmer.dart';
import 'package:bizkit/utils/show_dialogue/dailog.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PellAndPeltMsUserDetails extends StatelessWidget {
  const PellAndPeltMsUserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final pellAndPeltController = Get.find<PeltAndPellController>();
    WidgetsBinding.instance.addPersistentFrameCallback((_) {
      if (pellAndPeltController.availableMsPellAndPelt == null) {
        pellAndPeltController.getAvailableMsPellAndPelt();
      }
    });
    return SafeArea(
      child: Scaffold(
        body: RefreshIndicator(
          onRefresh: () async {
            pellAndPeltController.fetchMsPendingPellAndPeltReq('pending');
            pellAndPeltController.fetchMsAvailblePellAndPeltReq();
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PopupBackButton(
                  title: 'user Pell and Pelt',
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                        padding: const EdgeInsets.only(left: 15, right: 15),
                        child: Hero(
                          tag: pellAndPeltController
                                  .msUserDetailfromEmployeeList
                                  .value
                                  .employeeId ??
                              '',
                          child: Card(
                            elevation: 0,
                            child: ListTile(
                              leading: SizedBox(
                                height: 40,
                                width: 40,
                                child: NetworkImageWithLoader(
                                  radius: 30,
                                  pellAndPeltController
                                          .msUserDetailfromEmployeeList
                                          .value
                                          .profilePicture ??
                                      '',
                                  errorWidget: const CircleAvatar(
                                    radius: 20,
                                    backgroundColor: kblack,
                                    child: Icon(Icons.person, color: kwhite),
                                  ),
                                ),
                              ),
                              title: Text(
                                  pellAndPeltController
                                          .msUserDetailfromEmployeeList
                                          .value
                                          .name ??
                                      '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                        fontSize: 13,
                                      )),
                              subtitle: Text(
                                  pellAndPeltController
                                          .msUserDetailfromEmployeeList
                                          .value
                                          .email ??
                                      '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .displaySmall
                                      ?.copyWith(
                                          color: kGreyNormal, fontSize: 11)),
                              trailing: Card(
                                elevation: 0,
                                color: klightred,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 3, horizontal: 7),
                                  child: Text(
                                    pellAndPeltController
                                            .msUserDetailfromEmployeeList
                                            .value
                                            .status ??
                                        '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .displaySmall
                                        ?.copyWith(fontSize: 10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 15, right: 15, top: 10),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: Card(
                          elevation: 1,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10, right: 10),
                            child: GestureDetector(
                              onTap: () {
                                showPellAndPeltBottomSheet(context,
                                    pellAndPeltController:
                                        pellAndPeltController);
                              },
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Center(
                                    child: Text('Assign pell and pelt',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium),
                                  ),
                                  const Icon(Icons.arrow_circle_down_rounded)
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    SizedBox(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Text('Pending Requests',
                            style: Theme.of(context).textTheme.titleMedium),
                      ),
                    ),
                    Obx(() => pellAndPeltController
                            .msPellAndPeltPendingLoading.value
                        ? const Padding(
                            padding:
                                EdgeInsets.only(top: 15, left: 20, right: 40),
                            child: ShimmerLoader(
                                itemCount: 1, height: 220, width: 300),
                          )
                        : pellAndPeltController.msPellAndPeltPendingList.isEmpty
                            ? GestureDetector(
                                onTap: () {
                                  pellAndPeltController
                                      .fetchMsPendingPellAndPeltReq('pending');
                                },
                                child: SizedBox(
                                    height: 220,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        const Icon(Icons.refresh, color: kgrey),
                                        Center(
                                            child: Container(
                                                decoration: BoxDecoration(
                                                    color: kblack,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            20)),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 15,
                                                          right: 15,
                                                          top: 10,
                                                          bottom: 10),
                                                  child: Text(
                                                    pellAndPeltController
                                                            .msPellAndPeltPendingErrorCheck
                                                            .value
                                                        ? 'Try Again'
                                                        : 'Refresh',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            color: kwhite),
                                                  ),
                                                ))),
                                        kHeight5,
                                        !pellAndPeltController
                                                .msPellAndPeltPendingErrorCheck
                                                .value
                                            ? Text(
                                                'There is no pending requrests',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall)
                                            : const SizedBox()
                                      ],
                                    )),
                              )
                            : SizedBox(
                                height: 255.h,
                                child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: pellAndPeltController
                                        .msPellAndPeltPendingList.length,
                                    itemBuilder: (context, index) {
                                      final data = pellAndPeltController
                                          .msPellAndPeltPendingList[index];
                                      return PellAndPeltCard(
                                        isPending: true,
                                        loginTime: data.loginTime,
                                        logoutTime: data.logoutTime,
                                        fromDate: data.fromDate,
                                        toDate: data.toDate,
                                        pellAndPeltController:
                                            pellAndPeltController,
                                        pellAndPeltId: pellAndPeltController
                                            .msPellAndPeltPendingList[index].id,
                                      );
                                    }),
                              )),
                    kHeight10,
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text('Available Pell And Pelts',
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                    Obx(
                      () => pellAndPeltController
                              .msPellAndPeltavailableLoading.value
                          ? const Padding(
                              padding:
                                  EdgeInsets.only(top: 15, left: 20, right: 40),
                              child: ShimmerLoader(
                                  itemCount: 1, height: 220, width: 300),
                            )
                          : pellAndPeltController
                                  .msPellAndPeltavailbleList.isEmpty
                              ? GestureDetector(
                                  onTap: () {
                                    pellAndPeltController
                                        .fetchMsAvailblePellAndPeltReq();
                                  },
                                  child: SizedBox(
                                      height: 220,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.refresh,
                                              color: kgrey),
                                          Center(
                                              child: Container(
                                                  decoration: BoxDecoration(
                                                      color: kblack,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20)),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                            left: 15,
                                                            right: 15,
                                                            top: 10,
                                                            bottom: 10),
                                                    child: Text(
                                                      pellAndPeltController
                                                              .msPellAndPeltavailableErrorCheck
                                                              .value
                                                          ? 'Try Again'
                                                          : 'Refresh',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall
                                                          ?.copyWith(
                                                              color: kwhite),
                                                    ),
                                                  ))),
                                          kHeight5,
                                          !pellAndPeltController
                                                  .msPellAndPeltPendingErrorCheck
                                                  .value
                                              ? Text(
                                                  'There is no pell and pelt available',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .displaySmall)
                                              : const SizedBox()
                                        ],
                                      )),
                                )
                              : SizedBox(
                                  height: 220.h,
                                  child: ListView.builder(
                                      scrollDirection: Axis.horizontal,
                                      itemCount: pellAndPeltController
                                          .msPellAndPeltavailbleList.length,
                                      itemBuilder: (context, index) {
                                        final data = pellAndPeltController
                                            .msPellAndPeltavailbleList[index];
                                        return PellAndPeltCard(
                                          loginTime: data
                                              .availablePellAndPelt?.loginTime,
                                          logoutTime: data
                                              .availablePellAndPelt?.logoutTime,
                                          fromDate: data
                                              .availablePellAndPelt?.fromDate,
                                          toDate:
                                              data.availablePellAndPelt?.toDate,
                                        );
                                      }),
                                ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showPellAndPeltBottomSheet(BuildContext context,
      {PeltAndPellController? pellAndPeltController}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.all(16),
          height: MediaQuery.of(context).size.height *
              0.7, // Use 70% of screen height
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Select Pell and Pelt',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Expanded(
                child: Obx(() => ListView.builder(
                      itemCount: pellAndPeltController?.availableMsPellAndPelt
                              .value.availablePellAndPelt?.length ??
                          0, // Replace with your actual item count
                      itemBuilder: (context, index) {
                        final peltAndPellDetails = pellAndPeltController
                            ?.availableMsPellAndPelt
                            .value
                            .availablePellAndPelt?[index];
                        return Obx(() => (pellAndPeltController
                                    ?.assignPellAndPeltListLoading
                                    .contains(peltAndPellDetails?.id ?? '') ??
                                false)
                            ? const ShimmerLoaderTile(
                                height: 100,
                                width: double.infinity,
                              )
                            : GestureDetector(
                                onTap: () {
                                  showConfirmationDialog(
                                    title: 'Assign Pell and Pelt',
                                    actionButton: 'Assign',
                                    heading:
                                        'Are you sure you want to Assign this Pell and Pelt',
                                    context,
                                    onPressed: () {
                                      pellAndPeltController?.assignpPellAndPelt(
                                          branchId: pellAndPeltController
                                                  .availableMsPellAndPelt
                                                  .value
                                                  .branchId ??
                                              '',
                                          pellAndPeltId:
                                              peltAndPellDetails?.id ?? '');
                                    },
                                  );
                                },
                                child: Card(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  elevation: 2,
                                  child: Container(
                                    width: 320.w,
                                    // height: 90.h,
                                    decoration: BoxDecoration(
                                      borderRadius: kBorderRadius10,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15, top: 10, bottom: 10),
                                          child: Align(
                                            alignment: Alignment.topLeft,
                                            child: Text(
                                              peltAndPellDetails?.shift ?? '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        ),

                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            // kWidth10,
                                            Container(
                                              height: 35.h,
                                              width: 90.w,
                                              decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                      255, 233, 233, 233),
                                                  borderRadius:
                                                      BorderRadius.circular(5)),
                                              child: Center(
                                                  child: Text(
                                                peltAndPellDetails?.workMode ??
                                                    '',
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .displaySmall,
                                              )),
                                            ),
                                            // kWidth10,
                                            Container(
                                              height: 35.h,
                                              width: 90.w,
                                              decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                      255, 233, 233, 233),
                                                  borderRadius:
                                                      BorderRadius.circular(5)),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'Login',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ),
                                                  Text(
                                                      peltAndPellDetails
                                                              ?.loginTime ??
                                                          '',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall),
                                                ],
                                              ),
                                            ),
                                            // kWidth10,
                                            Container(
                                              height: 35.h,
                                              width: 90.w,
                                              decoration: BoxDecoration(
                                                  color: const Color.fromARGB(
                                                      255, 233, 233, 233),
                                                  borderRadius:
                                                      BorderRadius.circular(5)),
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    'Logout',
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .displaySmall
                                                        ?.copyWith(
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ),
                                                  Text(
                                                      peltAndPellDetails
                                                              ?.logoutTime ??
                                                          '',
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .displaySmall),
                                                ],
                                              ),
                                            ),
                                            // kWidth10,
                                          ],
                                        ),
                                        // adjustHieght(15),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 15,
                                              right: 10,
                                              top: 10,
                                              bottom: 15),
                                          child: Align(
                                            alignment: Alignment.topLeft,
                                            child: Text(
                                              peltAndPellDetails
                                                      ?.expectedLocationString ??
                                                  '',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .displaySmall,
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ));
                      },
                    )),
              ),
            ],
          ),
        );
      },
    );
  }
}
