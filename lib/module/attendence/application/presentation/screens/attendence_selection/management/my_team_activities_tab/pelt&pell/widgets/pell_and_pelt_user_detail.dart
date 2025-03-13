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
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PopupBackButton(
              title: 'user Pell and Pelt',
            ),
            Column(
              children: [
                Padding(
                    padding: const EdgeInsets.all(15),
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
                Text('Choose Available pell and pelt',
                    style: Theme.of(context).textTheme.titleMedium),
                SizedBox(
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
    );
  }
}
