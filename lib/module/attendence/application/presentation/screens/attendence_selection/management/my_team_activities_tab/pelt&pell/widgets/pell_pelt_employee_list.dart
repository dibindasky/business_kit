import 'package:animate_do/animate_do.dart';
import 'package:bizkit/core/routes/routes.dart';
import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/management/my_team_activities_tab/team_timesheet/widgets/employee_timesheet_container.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PellAndPeltMsEmployeeList extends StatelessWidget {
  const PellAndPeltMsEmployeeList({super.key});

  @override
  Widget build(BuildContext context) {
     return SafeArea(
       child: Scaffold(
         body: Column(
           children: [
            const PopupBackButton(title: 'Employee List',),
             Expanded(
               child: SingleChildScrollView(
                 child: Padding(
                   padding: const EdgeInsets.symmetric(horizontal: 1.0, vertical: 8.0),
                   child: Column(
                     children: [
                       ListView.separated(
                         physics: const NeverScrollableScrollPhysics(),
                         separatorBuilder: (context, index) => const SizedBox(
                           height: 1,
                         ),
                         itemCount: 5,
                         shrinkWrap: true,
                         itemBuilder: (context, index) {
                           return GestureDetector(
                             onTap: () {
                              GoRouter.of(context).pushNamed(Routes.attendancePellAndPeltMsUserDetials);
                             },
                             child: FadeInRight(
                               animate: true,
                               child: Hero(
                                 tag: 'employee id$index',
                                 child: const EmployeeTimeSheetContainer(
                                   employeProfile: chatSectionPersonDummyImg1,
                                   attendence: 'Leaves',
                                   employeDesignation: 'UI/UX Designer',
                                   employeName: 'Darrell Steward',
                                   attendenceColor: kyellow,
                                 ),
                               ),
                             ),
                           );
                         },
                       ),
                       ListView.separated(
                         physics: const NeverScrollableScrollPhysics(),
                         separatorBuilder: (context, index) => const SizedBox(
                           height: 1,
                         ),
                         itemCount: 1,
                         shrinkWrap: true,
                         itemBuilder: (context, index) {
                           return FadeInRight(
                             animate: true,
                             child: const EmployeeTimeSheetContainer(
                               employeProfile: dummyImg3,
                               attendence: 'Permit',
                               employeDesignation: 'Software Developer',
                               employeName: 'Courtney Henry',
                               attendenceColor: kblue,
                             ),
                           );
                         },
                       ),
                       ListView.separated(
                         physics: const NeverScrollableScrollPhysics(),
                         separatorBuilder: (context, index) => const SizedBox(
                           height: 1,
                         ),
                         itemCount: 3,
                         shrinkWrap: true,
                         itemBuilder: (context, index) {
                           return FadeInRight(
                             animate: true,
                             child: const EmployeeTimeSheetContainer(
                               employeProfile: userProfileDummy,
                               attendence: 'On Work',
                               employeDesignation: 'UI/UX Designer',
                               employeName: 'Albert Flores',
                               attendenceColor: kgreen,
                             ),
                           );
                         },
                       ),
                       ListView.separated(
                         physics: const NeverScrollableScrollPhysics(),
                         separatorBuilder: (context, index) => const SizedBox(
                           height: 1,
                         ),
                         itemCount: 1,
                         shrinkWrap: true,
                         itemBuilder: (context, index) {
                           return FadeInRight(
                             animate: true,
                             child: EmployeeTimeSheetContainer(
                               employeProfile: dummyImg3,
                               attendence: 'Off Day',
                               employeDesignation: 'Software Developer',
                               employeName: 'Leslie Alexander',
                               attendenceColor: kGreyNormal.withOpacity(0.3),
                             ),
                           );
                         },
                       ),
                       ListView.separated(
                         physics: const NeverScrollableScrollPhysics(),
                         separatorBuilder: (context, index) => const SizedBox(
                           height: 1,
                         ),
                         itemCount: 2,
                         shrinkWrap: true,
                         itemBuilder: (context, index) {
                           return FadeInRight(
                             animate: true,
                             child: const EmployeeTimeSheetContainer(
                               employeProfile: chatSectionPersonDummyImg1,
                               attendence: 'Leave',
                               employeDesignation: 'UI/UX Designer',
                               employeName: 'Darrell Steward',
                               attendenceColor: kyellow,
                             ),
                           );
                         },
                       ),
                     ],
                   ),
                 ),
               ),
             ),
           ],
         ),
       ),
     );
  }
}



