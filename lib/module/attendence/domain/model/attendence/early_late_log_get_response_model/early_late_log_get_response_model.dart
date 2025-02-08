import 'package:json_annotation/json_annotation.dart';

import 'pagination.dart';
import 'early_late_log_request_response.dart';

part 'early_late_log_get_response_model.g.dart';

@JsonSerializable()
class EarlyLateLogGetResponseModel {
  List<EarlyLateLogRequestResponse>? requests;
  Pagination? pagination;

  EarlyLateLogGetResponseModel({this.requests, this.pagination});

  factory EarlyLateLogGetResponseModel.fromJson(Map<String, dynamic> json) {
    return _$EarlyLateLogGetResponseModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$EarlyLateLogGetResponseModelToJson(this);
}
