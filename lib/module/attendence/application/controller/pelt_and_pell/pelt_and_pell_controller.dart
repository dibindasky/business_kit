import 'package:bizkit/module/attendence/data/service/pell_and_pelt/pell_and_pelt_service.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/pell_and_pelt_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';
import 'package:bizkit/module/attendence/domain/repository/service/pell_and_pelt_repo.dart';
import 'package:bizkit/packages/location/location_service.dart';
import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:get/get.dart';

class PeltAndPellController extends GetxController {
  final PellAndPeltRepo pellAndPeltService = PellAndPeltService();
  // Loading
  RxBool peltAndPellLoading = false.obs;

  /// all avalilvable
  RxList<PeltAndPellDetails> peltAndPellDetailsList =
      <PeltAndPellDetails>[].obs;
  Rx<PeltAndPellDetails> toDaysPellAndPelt = PeltAndPellDetails().obs;

  @override
  void onInit() {
    fetchPeltAndPellDetails();
    super.onInit();
  }

  Future<void> fetchPeltAndPellDetails() async {
    peltAndPellLoading.value = true;

    final result = await pellAndPeltService.getOwnPeltAndPellDetails();

    result.fold(
      (failure) {
        peltAndPellLoading.value = false;
      },
      (success) {
        peltAndPellDetailsList.value = success.data ?? [];

        /// find to days pell and pelt for
        for (var element in peltAndPellDetailsList) {
          if (element.availablePellAndPelt?.topPriority == true) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.requestedDetails == true &&
              DateTimeFormater.isTodayInRange(
                  element.availablePellAndPelt?.fromDate ?? '',
                  element.availablePellAndPelt?.toDate ?? '')) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.temporayDetails == true &&
              DateTimeFormater.isTodayInRange(
                  element.availablePellAndPelt?.fromDate ?? '',
                  element.availablePellAndPelt?.toDate ?? '')) {
            toDaysPellAndPelt.value = element;
            break;
          }
          if (element.defaultDetails == true) {
            toDaysPellAndPelt.value = element;
          }
        }
        peltAndPellDetailsList
            .removeWhere((e) => e.id == toDaysPellAndPelt.value.id);
        peltAndPellDetailsList.insert(0, toDaysPellAndPelt.value);
        peltAndPellLoading.value = false;
      },
    );
  }

  Future<String?> getCityFromLatLng(
      List<double>? cordinates) async { 
    if (cordinates == null || cordinates.length != 2) return null;
    final locationService = LocationService();
    return await locationService.getCityFromLatLng(
        cordinates[0], cordinates[1]);
}

  Future<void>peltAndPellRequest()async{
    final result= await pellAndPeltService.peltAndPellRequest(pellAndPeltRequest: PellAndPeltRequest());
    result.fold((failure){

    }, (success){
      
    });
  }
}
