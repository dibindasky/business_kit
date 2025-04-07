import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bizkit/module/attendence/data/service/ticket/ticket_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/create_report.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/document.dart';
import 'package:bizkit/module/attendence/domain/model/report/admin_side/admin_report_query/admin_report_query.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_model/conversation.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_model/ticket_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/department_report_model/department_report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/employee_side/report_respond/report_respond.dart';
import 'package:bizkit/module/attendence/domain/repository/service/ticket_repo.dart';
import 'package:bizkit/packages/file_picker/file_picker_helper.dart';
import 'package:bizkit/service/secure_storage/flutter_secure_storage.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';

class TicketController extends GetxController {
  final TicketRepo reportService = TicketService();

  ///this varibale for list of resolved report data.
  RxList<TicketModel> resolvedreportList = <TicketModel>[].obs;

  ///this varibale for list of pending report data.
  RxList<TicketModel> pendingreportList = <TicketModel>[].obs;

  ///this varibale for detailed report data.
  Rx<TicketModel> reportDetail = TicketModel().obs;

  ///for loading the fetch pending report
  RxBool pendingReportLoading = false.obs;

  ///for loading the fetch resolved report
  RxBool resolvedeportLoading = false.obs;

  ///this boolean variable created for fetch entire detail Loaing include the conversation data.
  RxBool fetchDetailLoading = false.obs;

  ///this boolean variable created for loading only to the conversation not for the entire data.
  RxBool fetchConversationLoading = false.obs;

  RxBool pendingErrorCheck = false.obs;

  RxBool attachmentDropDown=false.obs;

  ///function created for fetch the pending report list of datas.
  Future<void> fetchPendingReportList({bool refresh = false}) async {
    pendingErrorCheck.value = false;
    pendingreportList.value = [];
    pendingReportLoading.value = true;
    final result = fromAdmin
        ? await reportService.fetchAdminTicketList(
            adminReportQuery: AdminReportQuery(
                reportType: 'pending',
                departmentId: selectedPendingDepartment.value.id))
        : await reportService.fetchTicketsList(reportType: 'pending');
    result.fold((failed) {
      pendingErrorCheck.value = false;
      showCustomToast(
          message:
              "fetch Pending report List ${'failed to fetch pending reort list'}");
    }, (success) {
      pendingreportList.value = success;
      for (var data in pendingreportList) {
        log("pending report data ${data.toJson()}");
      }
    });
    pendingReportLoading.value = false;
  }

  ///varibale created for checking is this employee or organization
  bool fromAdmin = false;
  fromTab(bool value) {
    fromAdmin = value;
  }

  RxBool resolveErrorCheck = false.obs;

  ///function created for fetch resolved report list of datas.
  Future<void> fetchResolvedReportList({bool refresh = false}) async {
    resolveErrorCheck.value = false;
    resolvedreportList.value = [];
    resolvedeportLoading.value = true;
    final result = fromAdmin
        ? await reportService.fetchAdminTicketList(
            adminReportQuery: AdminReportQuery(
                reportType: 'resolved',
                departmentId: selectedResolvedDepartment.value.id))
        : await reportService.fetchTicketsList(reportType: 'resolved');
    result.fold((failed) {
      resolveErrorCheck.value = true;
      showCustomToast(
          message:
              "fetch Resolved Report List ${'failed to fetch reort detail'}");
    }, (success) {
      resolvedreportList.value = success;
      for (var data in resolvedreportList) {
        log("resolved report data ${data.toJson()}");
      }
    });
    resolvedeportLoading.value = false;
  }

  ///created for geting current caseId,it is sending to the report respond function.
  String caseid = '';

  ///function created for fetch the report detail data.
  Future<void> fetchReportDetail(
      {required String caseId,
      TicketModel? model,
      bool refresh = false}) async {
    caseid = caseId;
    if (model != null) {
      reportDetail.value = model;
    } else {
      reportDetail.value = TicketModel();
      fetchDetailLoading.value = true;
    }
    if (reportDetail.value.conversations?.isEmpty ?? true) {
      fetchConversationLoading.value = true;
    }
    if (refresh) {
      fetchDetailLoading.value = true;
    }
    final result = fromAdmin
        ? await reportService.fetchAdminTicketDetail(
            adminReportQuery: AdminReportQuery(caseId: caseId))
        : await reportService.fetchTicketDetail(caseId: caseId);
    result.fold((failed) {
      showCustomToast(message: 'failed to fetch detailed report');
    }, (success) {
      // showCustomToast(message: 'successfully fetch the detialed report');
      // print("report detail fetched data   ${success.toJson()}");
      for (Conversation data in success.conversations ?? <Conversation>[]) {
        print(data.toJson());
      }
      reportDetail.value = success;
    });
    fetchConversationLoading.value = false;
    fetchDetailLoading.value = false;
  }

  ///create report controller data
  Rx<CreateReport> createReportController = CreateReport().obs;

  ///create report loading variable
  RxBool createReportLoading = false.obs;

  final reportAboutController = TextEditingController();
  final reportSolutionController = TextEditingController();
  Rx<Department> selectedDepartment = Department().obs;
  Rx<Department> selectedPendingDepartment = Department().obs;
  Rx<Department> selectedResolvedDepartment = Department().obs;
  final reportDocuments = <Document>[].obs;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final RxBool departmentErrorCheckk = false.obs;

  ///function created for create report
  Future<void> createReport(BuildContext context) async {
    departmentErrorCheckk.value = selectedDepartment.value.id != null;
    if (formKey.currentState!.validate() && departmentErrorCheckk.value) {
      createReportLoading.value = true;
      reportDocuments.value = [];
      for (int i = 0; i < selectedFiles.length; i++) {
        reportDocuments.add(Document(
            document: base64Encode(
                File(selectedFiles[i].path ?? '').readAsBytesSync()),
            documentType: selectedFiles[i].extension == 'pdf'
                ? selectedFiles[i].extension
                : null));
      }

      CreateReport report = CreateReport(
        departmentId: selectedDepartment.value.id,
        reportAbout: reportAboutController.text,
        reportOrSolution: reportSolutionController.text,
        documents: reportDocuments,
      );
      final result = await reportService.createTicket(createReport: report);
      result.fold((failed) {
        showCustomToast(message: 'failed to create report');
      }, (success) {
        GoRouter.of(context).pop();
        fetchPendingReportList();
        showCustomToast(message: 'Report Created Successfully');
      });
      createReportLoading.value = false;
    }
  }

  Rx<DepartmentReportModel> departmentReport = DepartmentReportModel().obs;
  RxBool departmentReportLoading = false.obs;
  RxString? departmentType = 'Department'.obs;

  Future<void> fetchDepartmentReport({String? branchIdIfAdmin}) async {
    if (departmentReport.value == null) {
      departmentReportLoading.value = true;
    }
    final result = await reportService.getTicketDepartments(
        branchIdIfAdmin: branchIdIfAdmin);
    result.fold((failed) {
      // showCustomToast(message: 'failed to fetch department');
    }, (success) {
      departmentReport.value = success;
      // print("department fetched data   ${departmentReport.value.toJson()}");
    });
    departmentReportLoading.value = false;
  }

  // List of selected files for upload (e.g., attachments)
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  // Method to handle file selection
  void pickFiles() async {
    final result = await FilePickerHelper.pickFilesUnder1MB(
        allowedExtensions: ['pdf', 'png', 'jpg', 'jpeg']);
    if (result != null) {
      int j = 0;
      for (int i = (selectedFiles.length); i < 3; i++) {
        if (result.length > j) {
          selectedFiles.insert(0,result[j++]);
        }
      }
      if (selectedFiles.length + result.length > 3) {
        showCustomToast(message: 'max three files can be uploaded');
      }
    }
  }

  TextEditingController reportData = TextEditingController();

  RxBool reportRespondLoading = false.obs;

  String reportString = '';

  disableUserInteractionOnReportChat() {
    if (reportRespondLoading.value) reportData.text = reportString;
  }

  ///created for report respond in the report history screen ,like chat message.
  Future<void> reportRespond() async {
    if (reportResolveLoading.value ||
        reportRespondLoading.value ||
        reportData.text.isEmpty) return;
    reportRespondLoading.value = true;
    reportString = reportData.text;
    final result = await reportService.ticketRespond(
        reportRepond:
            ReportRespond(caseId: caseid, reportOrSolution: reportString),
        fromAdmin: fromAdmin);
    result.fold((failed) {
      showCustomToast(message: 'failed to respond report');
    }, (success) async {
      final userId = await SecureStorage.getUserId();
      // showCustomToast(message: 'Report respond send Successfully');
      String date = DateTimeFormater.formatDateTimeDDMMYYYYHHMMSS(
          DateTime.now(),
          convertToLocal: false);
      date = date.substring(0, date.length - 3);
      reportDetail.value = reportDetail.value.copyWith(conversations: [
        ...(reportDetail.value.conversations ?? []),
        Conversation(
            respondedFrom: fromAdmin ? userId : null,
            reportedFrom: fromAdmin ? null : userId,
            reportOrSolution: reportString,
            time: date)
      ]);
      reportData.clear();
      reportString = '';
      // fetchReportDetail(caseId: caseid, model: reportDetail.value);
    });

    reportRespondLoading.value = false;
  }

  RxBool reportResolveLoading = false.obs;

  ///function created for marking the report resolve.or re open
  Future<void> reportResolve({bool reOpen = false}) async {
    reportResolveLoading.value = true;
    final result = await reportService.ticketRespond(
        reportRepond: ReportRespond(
            caseId: caseid,
            status: reOpen == true ? '' : 'resolved',
            reOpen: reOpen == true ? true : null));
    result.fold((failed) {
      showCustomToast(
          message: reOpen
              ? 'failed to reopen the report'
              : 'failed to resolve the report');
    }, (success) {
      showCustomToast(
          message: reOpen
              ? 'Report reopened successfully'
              : 'Report resolved successfully');
      reportDetail.value =
          reportDetail.value.copyWith(status: reOpen ? 'pending' : 'resolved');
      if (reOpen) {
        pendingreportList.insert(0, reportDetail.value);
        resolvedreportList
            .removeWhere((data) => data.id == reportDetail.value.id);
      } else {
        resolvedreportList.insert(0, reportDetail.value);
        pendingreportList
            .removeWhere((data) => data.id == reportDetail.value.id);
      }
    });
    reportResolveLoading.value = false;
  }
}
