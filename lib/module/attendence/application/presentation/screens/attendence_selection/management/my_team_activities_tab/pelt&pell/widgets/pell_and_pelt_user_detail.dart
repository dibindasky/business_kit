import 'package:bizkit/module/attendence/application/presentation/screens/attendence_selection/widgets/pell_and_pelt_card_widget.dart';
import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:bizkit/utils/widgets/popup_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PellAndPeltMsUserDetails extends StatelessWidget {
  const PellAndPeltMsUserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PopupBackButton(
                title: 'user Pell and Pelt',
              ),
              Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: const EdgeInsets.only(left:  15,right: 15),
                      child: Hero(
                        tag: 'employee id4',
                        child: Card(
                          elevation: 0,
                          child: ListTile(
                            leading: const CircleAvatar(
                              radius: 20,
                              backgroundColor: kblack,
                              backgroundImage:
                                  AssetImage(chatSectionPersonDummyImg1),
                            ),
                            title: Text("employeName",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(
                                      fontSize: 13,
                                    )),
                            subtitle: Text("employeDesignation",
                                style: Theme.of(context)
                                    .textTheme
                                    .displaySmall
                                    ?.copyWith(color: kGreyNormal, fontSize: 11)),
                            trailing: Card(
                              elevation: 0,
                              color: kDarkRed,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 3, horizontal: 7),
                                child: Text(
                                  "attendence",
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
                    padding: const EdgeInsets.only(left:  15,right: 15,top: 10),
                    child: SizedBox(
                      width: double.infinity,
                      height: 50.h,
                      child: Card(
                        elevation: 1,
                        child: Padding(
                          padding: const EdgeInsets.only( left: 10,right: 10),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Center(
                                child: Text('Assign pell and pelt',
                                    style: Theme.of(context).textTheme.titleMedium),
                              ),
                              IconButton(onPressed: (){
                                        showPellAndPeltBottomSheet(context);    
                              }, icon:const Icon(Icons.arrow_circle_down_rounded))
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                const  SizedBox(
                    height: 10,
                  ),
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Text('Pending Requests',
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                  ),
                  SizedBox(
                    height: 220.h,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return const PellAndPeltCard();
                        }),
                  ),
                  kHeight10,
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text('Available Pell And Pelts',
                        style: Theme.of(context).textTheme.titleMedium),
                  ),
                  SizedBox(
                    height: 220.h,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        itemBuilder: (context, index) {
                          return const PellAndPeltCard();
                        }),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }


  void showPellAndPeltBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (BuildContext context) {
      return Container(
        padding: const EdgeInsets.all(16),
        height: MediaQuery.of(context).size.height * 0.7, // Use 70% of screen height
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
              child: ListView.builder(
                itemCount: 10, // Replace with your actual item count
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    elevation: 2,
                    child: Container(
                        width: 320.w,
                        // height: 90.h,
                        decoration: BoxDecoration(
                          borderRadius: kBorderRadius10,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 15, top: 10, bottom: 10),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  'Work Shift',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                // kWidth10,
                                Container(
                                  height: 35.h,
                                  width: 90.w,
                                  decoration: BoxDecoration(
                                      color: const Color.fromARGB(
                                          255, 233, 233, 233),
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Center(
                                      child: Text(
                                    'Work Mode',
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
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Login',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text('10:00 AM',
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
                                      borderRadius: BorderRadius.circular(5)),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Logout',
                                        style: Theme.of(context)
                                            .textTheme
                                            .displaySmall
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      Text('07:00 PM',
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
                                  left: 15, right: 10, top: 10, bottom: 15),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  'Manjeri, Malappuram, Kerala, India.',
                                  style:
                                      Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                  );
                },
              ),
            ),
          ],
        ),
      );
    },
  );
  }

}
