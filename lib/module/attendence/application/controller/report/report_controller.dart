import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:bizkit/module/attendence/data/service/report/report_service.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/create_report.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/create_report/document.dart';
import 'package:bizkit/module/attendence/domain/model/attendence/report_model/report_model.dart';
import 'package:bizkit/module/attendence/domain/model/report/department_report_model/department.dart';
import 'package:bizkit/module/attendence/domain/model/report/department_report_model/department_report_model.dart';
import 'package:bizkit/module/attendence/domain/repository/service/report_repo.dart';
import 'package:bizkit/packages/file_picker/file_picker_helper.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportController extends GetxController {
  final ReportRepo reportService = ReportService();

  ///this varibale for list of resolved report data.
  RxList<ReportModel> resolvedreportList = <ReportModel>[].obs;

  ///this varibale for list of pending report data.
  RxList<ReportModel> pendingreportList = <ReportModel>[].obs;

  ///this varibale for detailed report data.
  Rx<ReportModel> reportDetail = ReportModel().obs;

  ///for loading the fetch pending report
  RxBool pendingReportLoading = false.obs;

  ///for loading the fetch resolved report
  RxBool resolvedeportLoading = false.obs;

  ///this boolean variable created for fetch entire detail Loaing include the conversation data.
  RxBool fetchDetailLoading = false.obs;

  ///this boolean variable created for loading only to the conversation not for the entire data.
  RxBool fetchConversationLoading = false.obs;

  ///function created for fetch the pending report list of datas.
  Future<void> fetchPendingReportList({bool refresh = false}) async {
    pendingReportLoading.value = true;
    final result = await reportService.fetchReportList(reportType: 'pending');
    result.fold((failed) {
      showCustomToast(message: 'failed to fetch reort detail');
    }, (success) {
      pendingreportList.value = success;
      for (var data in pendingreportList) {
        log("pending report data ${data.toJson()}");
      }
    });
    pendingReportLoading.value = false;
  }

  ///function created for fetch resolved report list of datas.
  Future<void> fetchResolvedReportList({bool refresh = false}) async {
    resolvedeportLoading.value = true;
    final result = await reportService.fetchReportList(reportType: 'resolved');
    result.fold((failed) {
      showCustomToast(message: 'failed to fetch reort detail');
    }, (success) {
      resolvedreportList.value = success;
      for (var data in resolvedreportList) {
        log("resolved report data ${data.toJson()}");
      }
    });
    resolvedeportLoading.value = false;
  }

  ///function created for fetch the report detail data.
  Future<void> fetchReportDetail(
      {required String caseId,
      ReportModel? model,
      bool refresh = false}) async {
    if (model != null) {
      reportDetail.value = model;
      fetchConversationLoading.value = true;
    } else {
      reportDetail.value = ReportModel();
      fetchConversationLoading.value = true;
      fetchDetailLoading.value = true;
    }
    if (refresh) {
      fetchConversationLoading.value = true;
      fetchDetailLoading.value = true;
    }
    final result = await reportService.fetchReportDetail(caseId: ' ');
    result.fold((failed) {
      showCustomToast(message: 'failed to fetch detailed report');
    }, (success) {
      showCustomToast(message: 'successfully fetch the detialed report');
      print("report detail fetched data   ${success.toJson()}");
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
  final reportDocuments = <Document>[].obs;

  ///function created for create report
  Future<void> createReport() async {
    createReportLoading.value = true;
    reportDocuments.value = [];
    for (int i = 0; i < selectedFiles.length; i++) {
      reportDocuments.add(Document(
          document:
              base64Encode(File(selectedFiles[i].path ?? '').readAsBytesSync()),
          documentType: selectedFiles[i].path));
    }

    CreateReport report = CreateReport(
      departmentId: selectedDepartment.value.id,
      reportAbout: reportAboutController.text,
      reportOrSolution: reportSolutionController.text,
      documents: reportDocuments,
    );

    final result = await reportService.createReport(createReport: report);
    result.fold((failed) {
      showCustomToast(message: 'failed to create report');
    }, (success) {
      showCustomToast(message: 'Report Created Successfully');
    });
    createReportLoading.value = false;
  }

  Rx<DepartmentReportModel> departmentReport = DepartmentReportModel().obs;
  RxBool departmentReportLoading = false.obs;
  RxString? departmentType = 'Department'.obs;

  Future<void> fetchDepartmentReport({String? branchIdIfAdmin}) async {
    departmentReportLoading.value = true;
    final result = await reportService.getReportDepartments(
        branchIdIfAdmin: branchIdIfAdmin);
    result.fold((failed) {
      showCustomToast(message: 'failed to fetch department');
    }, (success) {
      departmentReport.value = success;
      print("department fetched data   ${departmentReport.value.toJson()}");
    });
    departmentReportLoading.value = false;
  }

  // List of selected files for upload (e.g., attachments)
  RxList<PlatformFile> selectedFiles = <PlatformFile>[].obs;

  // Method to handle file selection
  void pickFiles() async {
    final result = await FilePickerHelper.pickFilesUnder1MB();
    if (result != null) {
      int j = 0;
      for (int i = (selectedFiles.length); i < 3; i++) {
        if (result.length > j) {
          selectedFiles.add(result[j++]);
        }
      }
      if (selectedFiles.length + result.length > 3) {
        showCustomToast(message: 'max three files can be uploaded');
      }
    }
  }
}
