import 'package:json_annotation/json_annotation.dart';

import 'available_pell_and_pelt.dart';

part 'pell_and_pelt_details.g.dart';

@JsonSerializable()
class PeltAndPellDetails {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'available_pell_and_pelt')
  AvailablePellAndPelt? availablePellAndPelt;
  @JsonKey(name: 'temporay_details')
  bool? temporayDetails;
  @JsonKey(name: 'requested_details')
  bool? requestedDetails;
  @JsonKey(name: 'default_details')
  bool? defaultDetails;
  @JsonKey(name: 'available_work_modes')
  List<String>? availableWorkModes;

  PeltAndPellDetails(
      {this.id,
      this.availablePellAndPelt,
      this.temporayDetails,
      this.defaultDetails,
      this.requestedDetails,
      this.availableWorkModes,
      });

  factory PeltAndPellDetails.fromJson(Map<String, dynamic> json) =>
      _$PeltAndPellDetailsFromJson(json);

  Map<String, dynamic> toJson() => _$PeltAndPellDetailsToJson(this);
}
