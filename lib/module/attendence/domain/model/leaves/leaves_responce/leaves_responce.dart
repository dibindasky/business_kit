import 'package:json_annotation/json_annotation.dart';

import 'pagination.dart';
import 'request.dart';

part 'leaves_responce.g.dart';

@JsonSerializable()
class LeavesResponce {
  List<Request>? requests;
  Pagination? pagination;

  LeavesResponce({this.requests, this.pagination});

  factory LeavesResponce.fromJson(Map<String, dynamic> json) {
    return _$LeavesResponceFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeavesResponceToJson(this);
}
