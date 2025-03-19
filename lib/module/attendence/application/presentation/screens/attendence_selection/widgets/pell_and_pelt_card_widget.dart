import 'package:bizkit/utils/constants/colors.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

class PellAndPeltCard extends StatelessWidget {
  const PellAndPeltCard({
    super.key,
    this.loginTime,
    this.logoutTime,
    this.fromDate,
    this.toDate,
  });
  final String? loginTime;
  final String? logoutTime;
  final String? fromDate;
  final String? toDate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Card(
        elevation: 1,
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.login_outlined,
                  title: 'Login',
                  time: loginTime ?? ''),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.logout_outlined,
                  title: 'Logout',
                  time: logoutTime ?? ''),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.date_range,
                  title: 'From Date',
                  time: fromDate ?? ''),
              kHeight15,
              pellAndPeltCardDetails(context,
                  icon: Icons.date_range_outlined,
                  title: 'To Date',
                  time: toDate ?? ''),
            ],
          ),
        ),
      ),
    );
  }

  Container pellAndPeltCardDetails(BuildContext context,
      {required IconData icon, required String title, required String time}) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
          border: Border.all(color: kGrayLight),
          borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                child: Row(
                  children: [
                    kWidth10,
                    Icon(
                      icon,
                      color: kneon,
                      size: 17,
                    ),
                    kWidth10,
                    Text(title, style: Theme.of(context).textTheme.displaySmall)
                  ],
                ),
              ),
            ),
            Container(
              height: 15,
              width: 1.5,
              color: kneonShade,
            ),
            Expanded(
                child: Center(
                    child: Text(time,
                        style: Theme.of(context).textTheme.displaySmall)))
          ],
        ),
      ),
    );
  }
}
