import 'package:json_annotation/json_annotation.dart';

import 'casual.dart';
import 'emergency.dart';
import 'sick.dart';

part 'leave_stats.g.dart';

@JsonSerializable()
class LeaveStats {
  Casual? casual;
  Sick? sick;
  Emergency? emergency;

  LeaveStats({this.casual, this.sick, this.emergency});

  factory LeaveStats.fromJson(Map<String, dynamic> json) {
    return _$LeaveStatsFromJson(json);
  }

  Map<String, dynamic> toJson() => _$LeaveStatsToJson(this);
}
