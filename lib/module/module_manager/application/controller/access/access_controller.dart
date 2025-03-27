import 'dart:async';
import 'dart:developer';

import 'package:bizkit/module/module_manager/data/local_storage/local_storage_preference.dart';
import 'package:bizkit/module/module_manager/data/sqflite/users_local_service.dart';
import 'package:bizkit/module/module_manager/domain/model/access/access.dart';
import 'package:bizkit/module/module_manager/domain/repository/sqflite/users_local_service_repo.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class AccessController extends GetxController {
  UsersLocalRepo userLocalService = UsersLocalService();

  /// list of access user has
  RxList<Access> accessList = <Access>[].obs;

  /// role of current user
  RxString userRole = 'user'.obs;

  /// employee id of current user
  RxString employeId = ''.obs;

  /// show attendance management tab
  /// currently have given access true to every employee because
  /// team time sheet and calender should be shown to every one
  RxBool showAttendaceManagementTab = true.obs;

  /// has access to leaveManagent
  RxBool accessToLeaveManagement = false.obs;

  /// has access to leave approval or rejection
  RxBool accessToLeaveManagementApprovalOrRejection = false.obs;

  /// has access to pell and pelt
  RxBool accessToPellAndPeltManagement = false.obs;

  /// has access to pell and pelt approval or rejection
  RxBool accessToPellAndPeltManagementApprovalOrRejection = false.obs;

  /// has access to holiday or calender
  RxBool accessToHolidayManagement = false.obs;

  /// has access to report
  RxBool accessToReportManagement = false.obs;

  /// has access to report rplay
  RxBool accessToReportManagementReplay = false.obs;

  /// access checking loading
  RxBool accessCheckingLoading = false.obs;

  /// initilze all the user data [userRole],[employeId],[accessList]
  Future<void> initUserData() async {
    await getUserRole();
    await getEmployeeId();
    await getUserAccess();
    showAttendanceManagementTab();
    checkAccess();
  }

  /// is an employee loged in
  bool isEmployee() => userRole.value == 'employee';

  /// is a normal user loged in
  bool isUser() => userRole.value == 'user';

  /// get the current logged user role, will return the role and set it to [userRole]
  Future<String> getUserRole() async {
    userRole.value = await SecureStorage.getRoll();
    return userRole.value;
  }

  /// return the logind employee id and store it in [employeId]
  Future<String> getEmployeeId() async {
    employeId.value = await LocalStoragePreference.getEmpId();
    return employeId.value;
  }

  /// get all the access available for the current user and store it in [accessList]
  Future<void> getUserAccess() async {
    accessList.value = [];
    final response = await userLocalService.getAccessFromLocalStorage();
    response.fold((l) => accessList.value = [], (r) {
      accessList.value = r;
    });
  }

  /// check wether the current user have access to the attendance module management tab to view or manage the employees,
  /// by checking the access of the current user if any of the module in that tab have access to it will return true
  bool showAttendanceManagementTab() {
    return true;

    /// not needed for now.. tab should be there for every one
    // showAttendaceManagementTab.value = false;
    // for (Access access in accessList) {
    //   if (access.comesUnder == 'attendence') {
    //     switch (access.access) {
    //       case Access.pellAndPeltManagement:
    //         if (access.permissions?.isNotEmpty ?? false) {
    //           showAttendaceManagementTab.value = true;
    //         }
    //         break;
    //       case Access.leaveManagement:
    //         if (access.permissions?.isNotEmpty ?? false) {
    //           showAttendaceManagementTab.value = true;
    //         }
    //         break;
    //       case Access.holidayManagement:
    //         if (access.permissions?.isNotEmpty ?? false) {
    //           showAttendaceManagementTab.value = true;
    //         }
    //         break;
    //       case Access.reportManagement:
    //         if (access.permissions?.isNotEmpty ?? false) {
    //           showAttendaceManagementTab.value = true;
    //         }
    //         break;
    //       default:
    //     }
    //     if (showAttendaceManagementTab.value) {
    //       return showAttendaceManagementTab.value;
    //     }
    //   }
    // }
    // return showAttendaceManagementTab.value;
  }

  /// check access for tab bar items
  void checkAccess() {
    accessCheckingLoading.value = true;
    for (var x in accessList) {
      log('access -> ${x.access} >>> "${x.permissions?.last}"');
    }
    hasAccessToHolidayManagement();
    hasAccessToLeaveManagement();
    hasAccessToPellAndPeltManagement();
    hasAccessToReportManagement();
    Timer(const Duration(milliseconds: 100), () {
      accessCheckingLoading.value = false;
    });
  }

  /// check wether user have access to leave management module
  bool hasAccessToLeaveManagement() {
    accessToLeaveManagement.value = false;
    final index = accessList.indexWhere(((a) =>
        a.comesUnder == 'attendence' && (a.access == Access.leaveManagement)));
    if (index != -1) {
      accessToLeaveManagement.value =
          (accessList[index].permissions ?? []).contains('read');
      accessToLeaveManagementApprovalOrRejection.value =
          (accessList[index].permissions ?? []).contains('accept-reject');
    }
    return accessToLeaveManagement.value;
  }

  /// check wether user have access to pell and pelt management module
  bool hasAccessToPellAndPeltManagement() {
    accessToPellAndPeltManagement.value = false;
    final index = accessList.indexWhere(((a) =>
        a.comesUnder == 'attendence' &&
        (a.access == Access.pellAndPeltManagement)));
    if (index != -1) {
      accessToPellAndPeltManagement.value =
          (accessList[index].permissions ?? []).contains('read');
      accessToPellAndPeltManagementApprovalOrRejection.value =
          (accessList[index].permissions ?? []).contains('accept-reject');
    }
    return accessToPellAndPeltManagement.value;
  }

  /// check wether user have access to holiday management module
  bool hasAccessToHolidayManagement() {
    final index = accessList.indexWhere(((a) =>
        a.comesUnder == 'attendence' &&
        (a.access == Access.holidayManagement)));
    accessToHolidayManagement.value =
        (index != -1) && (accessList[index].permissions ?? []).isNotEmpty;

    return accessToHolidayManagement.value;
  }

  /// check wether user have report management module
  bool hasAccessToReportManagement() {
    accessToReportManagement.value = false;
    final index = accessList.indexWhere(((a) =>
        a.comesUnder == 'attendence' && (a.access == Access.reportManagement)));
    if (index != -1) {
      accessToReportManagement.value =
          (accessList[index].permissions ?? []).contains('read');
      accessToReportManagementReplay.value =
          (accessList[index].permissions ?? []).contains('respond');
    }
    return accessToReportManagement.value;
  }
}
