import 'package:json_annotation/json_annotation.dart';

import 'available_pell_and_pelt.dart';

part 'datum.g.dart';

@JsonSerializable()
class PeltAndPellDetails {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'available_pell_and_pelt')
  AvailablePellAndPelt? availablePellAndPelt;
  @JsonKey(name: 'temporay_details')
  bool? temporayDetails;

  PeltAndPellDetails(
      {this.id, this.availablePellAndPelt, this.temporayDetails});

  factory PeltAndPellDetails.fromJson(Map<String, dynamic> json) =>
      _$DatumFromJson(json);

  Map<String, dynamic> toJson() => _$DatumToJson(this);
}
