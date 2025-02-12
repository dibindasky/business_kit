import 'package:json_annotation/json_annotation.dart';

part 'leave_balance_model.g.dart';

@JsonSerializable()
class LeaveBalanceModel {
  int? taken;
  int? available;

  LeaveBalanceModel({this.taken, this.available});

  factory LeaveBalanceModel.fromJson(Map<String, dynamic> json) {
    return _$LeaveBalanceModelFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveBalanceModelToJson(this);
}
