import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/controller/pelt_and_pell/pelt_and_pell_controller.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/event_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class AttendencePeltAndPellCard extends StatelessWidget {
  const AttendencePeltAndPellCard(
      {super.key, required this.peltAndPellDetails});
  final PeltAndPellDetails peltAndPellDetails;

  @override
  Widget build(BuildContext context) {
    final peltAndPellController=Get.find<PeltAndPellController>();
    return Card(
      elevation: 1,
      child: Container(
        width: 361.w,
        height: 190.h,
        decoration: BoxDecoration(
          borderRadius: kBorderRadius20,
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text('Your Pell And Pelt',
                  style: Theme.of(context).textTheme.displaySmall),
              Row(
                children: [
                  const Padding(
                    padding: EdgeInsets.only(left: 10),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundImage: AssetImage(
                        demoPerosnImgPeltandpell,
                      ),
                    ),
                  ),
                  adjustWidth(10.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: Text(
                          'Olivia Williams  (Name)',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 13.sp, color: kneon),
                        ),
                      ),
                      adjustHieght(5.h),
                      Container(
                        width: 100.w,
                        height: 25.h,
                        decoration: BoxDecoration(
                            borderRadius: kBorderRadius25, color: kblack),
                        child: Center(
                          child: Text(
                            'UXUI Designer  (Designation)',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(fontSize: 10.sp),
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 70, left: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        Text(
                          'LOCATION',
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                        FutureBuilder(
                          future: Get.find<PeltAndPellController>()
                              .getCityFromLatLng(peltAndPellDetails
                                      .availablePellAndPelt
                                      ?.locationCoordinates ??
                                  []),
                          builder: (context, snapshot) {
                            return Text(
                              snapshot.data ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .displayMedium
                                  ?.copyWith(fontSize: 12.sp),
                            );
                          },
                        )
                      ],
                    ),
                    Column(
                      children: [
                        Text('LOGIN TIME',
                            style: Theme.of(context).textTheme.displaySmall),
                        Text(
                          peltAndPellDetails.availablePellAndPelt?.loginTime??'',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(fontSize: 12.sp),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  EventButton(
                    borderRadius: 5,
                    color: neonNewLinearGradient,
                    textColr: kneon,
                    outlineBorder: true,
                    outlineBorderClr: kneon,
                    text: 'Change PELT / PELL',
                    onTap: () {},
                  ),
                  EventButton(
                    borderRadius: 5,
                    color: neonNewLinearGradient,
                    textColr: kwhite,
                    showGradiant: false,
                    outlineBorder: false,
                    text: 'Request change',
                    onTap: () {
                      GoRouter.of(context)
                          .pushNamed(Routes.attendencePeltAndPellRequestChange);
                          peltAndPellController.loginTimeReq.value='';
                          peltAndPellController.logoutTimeReq.value='';
                          peltAndPellController.fromDateController.text='';
                          peltAndPellController.toDateController.text='';
                          peltAndPellController.peltOptionReq.value='';
                          peltAndPellController.reasonController.text='';
                          peltAndPellController.errorCheckReq.value=false;
                          peltAndPellController.pellAndPeltReqLoading.value=false;
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
