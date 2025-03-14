import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/available_ms_pell_and_pelt/available_ms_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:dartz/dartz.dart';

import '../../model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';

abstract class PellAndPeltRepo {
  Future<Either<Failure, OwnPeltAndPellDetails>> getOwnPeltAndPellDetails();
  Future<Either<Failure, SuccessResponseModel>> peltAndPellRequest(
      {required PellAndPeltRequest pellAndPeltRequest});
  Future<Either<Failure, List<PendingPellAndPeltReq>>> pellAndPeltPendingReq(
      {required String pendingOrReject});
      Future<Either<Failure,AvailableMsPellAndPelt>>availableMsPellAndPelt();
}
