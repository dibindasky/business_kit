import 'package:bizkit/core/api_endpoints/api_endpoints.dart';
import 'package:bizkit/core/model/failure/failure.dart';
import 'package:bizkit/module/attendence/domain/model/team/my_team_response/my_team_response.dart';
import 'package:bizkit/module/attendence/domain/model/team/team_time_sheet_response/team_time_sheet_response.dart';
import 'package:bizkit/module/attendence/domain/repository/service/team_repo.dart';
import 'package:bizkit/service/api_service/api_service.dart';
import 'package:bizkit/utils/constants/constant.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

@injectable
@LazySingleton(as: TeamRepo)
class TeamService implements TeamRepo {
  final ApiService apiService = ApiService();
  @override
  Future<Either<Failure, TeamTimeSheetResponse>> getTeam() async {
    try {
      final response = await apiService.get(ApiEndPoints.getTeams);
      return Right(TeamTimeSheetResponse.fromJson(response.data));
    } on DioException catch (_) {
      return Left(Failure(message: errorMessage));
    } catch (e) {
      return Left(Failure(message: errorMessage));
    }
  }

  @override
  Future<Either<Failure, MyTeamResponse>> getMyTeams() async {
    try {
      final response = await apiService.get(ApiEndPoints.getMyTeams);
      return Right(MyTeamResponse.fromJson(response.data));
    } on DioException catch (_) {
      return Left(Failure(message: errorMessage));
    } catch (e) {
      return Left(Failure(message: errorMessage));
    }
  }
}
