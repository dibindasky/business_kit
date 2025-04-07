import 'dart:developer';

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

  PeltAndPellDetails({
    this.id,
    this.availablePellAndPelt,
    this.temporayDetails,
    this.defaultDetails,
    this.requestedDetails,
    this.availableWorkModes,
  });

  /// data of available pell and pelt is giving in two differnt ways
  /// in same response will have requested and assigned in assigned available pell and pelt will be there
  /// in requesested all will be there in the first map
  factory PeltAndPellDetails.fromJson(Map<String, dynamic> json) {
    // _$PeltAndPellDetailsFromJson(json);
    return PeltAndPellDetails(
      id: json['_id'] as String?,
      availablePellAndPelt: json['available_pell_and_pelt'] == null
          ? AvailablePellAndPelt.fromJson(json)
          : AvailablePellAndPelt.fromJson(
              json['available_pell_and_pelt'] as Map<String, dynamic>),
      temporayDetails: json['temporay_details'] as bool?,
      defaultDetails: json['default_details'] as bool?,
      requestedDetails: json['requested_details'] as bool?,
      availableWorkModes: (json['available_work_modes'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
  }

  Map<String, dynamic> toJson() => _$PeltAndPellDetailsToJson(this);

  bool showLateReasonField() {
    if (availablePellAndPelt?.loginTime == null) return false;
    final time = (availablePellAndPelt?.loginTime?.split(':') ?? ['00', '00'])
        .map((e) => int.parse(e))
        .toList();
    final today = DateTime.now();
    final date = DateTime(today.year, today.month, today.day)
        .add(Duration(hours: time.first, minutes: time.last));
    if (date
        .add(Duration(
            minutes:
                int.tryParse(availablePellAndPelt?.bufferTime ?? "0") ?? 0))
        .isBefore(DateTime.now())) {
      return true;
    }
    return false;
  }


}
