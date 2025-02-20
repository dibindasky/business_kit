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

  /// initilze all the user data [userRole],[employeId],[accessList]
  Future<void> initUserData() async {
    await getUserRole();
    await getEmployeeId();
    await getUserAccess();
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
    bool hasAccess = false;
    for (Access access in accessList) {
      if (access.comesUnder == 'attendence') {
        switch (access.access) {
          case Access.pellAndPeltManagement:
            if (access.permissions?.isNotEmpty ?? false) {
              hasAccess = true;
            }
            break;
          case Access.leaveManagement:
            if (access.permissions?.isNotEmpty ?? false) {
              hasAccess = true;
            }
            break;
          case Access.holidayManagement:
            if (access.permissions?.isNotEmpty ?? false) {
              hasAccess = true;
            }
            break;
          case Access.reportManagement:
            if (access.permissions?.isNotEmpty ?? false) {
              hasAccess = true;
            }
            break;
          default:
            log('access not found in attendance management -> ${access.access}');
        }
        if (hasAccess) return hasAccess;
      }
    }
    return hasAccess;
  }

  /// check wether user have access to leave management module
  bool hasAccessToLeaveManagement() {
    final index =
        accessList.indexWhere(((a) => a.access == Access.leaveManagement));
    if (index == -1) return false;
    return true;
  }

  /// check wether user have access to pell and pelt management module
  bool hasAccessToPellAndPeltManagement() {
    final index = accessList
        .indexWhere(((a) => a.access == Access.pellAndPeltManagement));
    if (index == -1) return false;
    return true;
  }

  /// check wether user have access to holiday management module
  bool hasAccessToHolidayManagement() {
    final index =
        accessList.indexWhere(((a) => a.access == Access.holidayManagement));
    if (index == -1) return false;
    return true;
  }

  /// check wether user have report management module
  bool hasAccessToReportManagement() {
    final index =
        accessList.indexWhere(((a) => a.access == Access.reportManagement));
    if (index == -1) return false;
    return true;
  }
}
