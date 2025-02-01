import 'package:json_annotation/json_annotation.dart';

import 'pell_and_pelt_details.dart';

part 'own_pelt_and_pell_details.g.dart';

@JsonSerializable()
class OwnPeltAndPellDetails {
  List<PeltAndPellDetails>? data;

  OwnPeltAndPellDetails({this.data});

  factory OwnPeltAndPellDetails.fromJson(Map<String, dynamic> json) {
    return _$OwnPeltAndPellDetailsFromJson(json);
  }

  Map<String, dynamic> toJson() => _$OwnPeltAndPellDetailsToJson(this);
}
