import 'package:bizkit/module/attendence/application/presentation/screens/home/widgets/activity_container_widget.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/attendence_responce/attendance_record.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:flutter/material.dart';

class AttendanceTimeSheetListActivity extends StatelessWidget {
  const AttendanceTimeSheetListActivity(
      {super.key, required this.attendanceRecords});

  final List<AttendanceRecord> attendanceRecords;

  @override
  Widget build(BuildContext context) {
    if (attendanceRecords.isEmpty) {
      return Align(
          alignment: Alignment.topCenter,
          child: Text('No activities to show',
              style: Theme.of(context).textTheme.displaySmall));
    }

    // Calculate total items (login and logout entries)
    int totalItems = 0;
    for (var record in attendanceRecords) {
      if (record.loginTime != null) totalItems++;
      if (record.logoutTime != null) totalItems++;
    }

    return SizedBox(
      width: double.infinity,
      child: RefreshIndicator(
        onRefresh: () async {},
        child: ListView.separated(
          reverse: true,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => kHeight5,
          itemCount: totalItems,
          itemBuilder: (context, index) {
            // Find the correct record and determine if it's a login or logout
            int currentRecord = 0;
            bool isLogin = true;
            int processedItems = 0;

            for (int i = 0; i < attendanceRecords.length; i++) {
              if (attendanceRecords[i].loginTime != null) {
                if (processedItems == index) {
                  currentRecord = i;
                  isLogin = true;
                  break;
                }
                processedItems++;
              }

              if (attendanceRecords[i].logoutTime != null) {
                if (processedItems == index) {
                  currentRecord = i;
                  isLogin = false;
                  break;
                }
                processedItems++;
              }
            }

            final record = attendanceRecords[currentRecord];

            // Get marked by information
            String markedByText = '';
            if (isLogin && record.loginMarkedBy != null) {
              markedByText = 'Marked by: ${record.loginMarkedBy?.name ?? ''}';
            } else if (!isLogin && record.logoutMarkedBy != null) {
              markedByText = 'Marked by: ${record.logoutMarkedBy?.name ?? ''}';
            }

            return AttendenceActivityContainerWidget(
              color: isLogin
                  ? const Color(0xFFE3F8E9)
                  : const Color(0xFFFEC8C3), // Green for login, Red for logout
              icon: isLogin ? Icons.login : Icons.logout,
              title: isLogin ? 'Clock-In' : 'Clock-Out',
              subTitle: isLogin
                  ? (record.loginLocationString ?? '')
                  : (record.logoutLocationString ?? '') 
              //  markedByText.isEmpty
              //     ? (record.loginLocationString ?? 'Location not available')
              //     : markedByText
              ,
              trailingStatus: '',
              trailingTime: isLogin
                  ? (record.loginTime ?? '')
                  : (record.logoutTime ?? ''),
              width: double.infinity,
            );
          },
        ),
      ),
    );
  }
}
