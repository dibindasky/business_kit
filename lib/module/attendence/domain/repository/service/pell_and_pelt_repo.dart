import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/core/model/success_response_model/success_response_model.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/assign_pell_and_pelt/assign_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/available_ms_pell_and_pelt/available_ms_pell_and_pelt.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/get_pell_and_pelt_query/get_pell_and_pelt_query.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/own_pelt_and_pell_details/own_pelt_and_pell_details.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject/pell_and_pelt_accept_or_reject.dart';
import 'package:bizkit/module/attendence/domain/model/pelt_and_pell/pending_pell_and_pelt_req/pending_pell_and_pelt_req.dart';
import 'package:dartz/dartz.dart';

import '../../model/pelt_and_pell/pell_and_pelt_request/pell_and_pelt_request.dart';

abstract class PellAndPeltRepo {
  Future<Either<Failure, OwnPeltAndPellDetails>> getOwnPeltAndPellDetails({String? employeeId});
  Future<Either<Failure, SuccessResponseModel>> peltAndPellRequest(
      {required PellAndPeltRequest pellAndPeltRequest});
  Future<Either<Failure, List<PendingPellAndPeltReq>>> pellAndPeltPendingReq(
      {required GetPellAndPeltQuery pendingOrReject});
  Future<Either<Failure, AvailableMsPellAndPelt>> availableMsPellAndPelt();
  Future<Either<Failure, SuccessResponseModel>> assignMsPellAndPelt(
      {required AssignPellAndPelt assignPellAndPelt});
  Future<Either<Failure, SuccessResponseModel>> msAcceptOrReject(
      {required PellAndPeltAcceptOrReject pellAndPeltAcceptOrReject});
}
