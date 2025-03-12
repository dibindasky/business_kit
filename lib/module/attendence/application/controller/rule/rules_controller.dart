import 'package:bizkit/module/attendence/data/service/rule/rules_service.dart';
import 'package:bizkit/module/attendence/domain/model/rules/rules.dart';
import 'package:bizkit/module/attendence/domain/repository/service/rules_repo.dart';
import 'package:bizkit/utils/snackbar/flutter_toast.dart';
import 'package:get/get.dart';

class RulesController extends GetxController {
  final RulesRepo rulesService = RulesService();

  ///created for get the rules data.
  Rx<Rules> rule = Rules().obs;

  RxBool ruleLoading = false.obs;
  RxBool ruleError = false.obs;

  fetchRules() async {
    ruleError.value=false;
    ruleLoading.value = true;
    final result = await rulesService.getRules();
    result.fold((left) {
      ruleError.value = true;
      showCustomToast(message: 'failed to fetch the rules');
    }, (right) {
      rule.value = right;
      
    });
    ruleLoading.value = false;
  }
}
