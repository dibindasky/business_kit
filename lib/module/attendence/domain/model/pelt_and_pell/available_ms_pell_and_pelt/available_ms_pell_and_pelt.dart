import 'package:json_annotation/json_annotation.dart';

import 'available_pell_and_pelt.dart';

part 'available_ms_pell_and_pelt.g.dart';

@JsonSerializable()
class AvailableMsPellAndPelt {
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'branch_id')
  String? branchId;
  @JsonKey(name: 'available_pell_and_pelt')
  List<AvailablePellAndPelt>? availablePellAndPelt;
  @JsonKey(name: 'buffer_distance')
  String? bufferDistance;
  @JsonKey(name: 'branch_name')
  String? branchName;
  @JsonKey(name: 'branch_location')
  String? branchLocation;

  AvailableMsPellAndPelt({
    this.id,
    this.branchId,
    this.availablePellAndPelt,
    this.bufferDistance,
    this.branchName,
    this.branchLocation,
  });

  factory AvailableMsPellAndPelt.fromJson(Map<String, dynamic> json) {
    return _$AvailableMsPellAndPeltFromJson(json);
  }

  Map<String, dynamic> toJson() => _$AvailableMsPellAndPeltToJson(this);

  AvailableMsPellAndPelt copyWith({
    String? id,
    String? branchId,
    List<AvailablePellAndPelt>? availablePellAndPelt,
    String? bufferDistance,
    String? branchName,
    String? branchLocation,
  }) {
    return AvailableMsPellAndPelt(
      id: id ?? this.id,
      branchId: branchId ?? this.branchId,
      availablePellAndPelt: availablePellAndPelt ?? this.availablePellAndPelt,
      bufferDistance: bufferDistance ?? this.bufferDistance,
      branchName: branchName ?? this.branchName,
      branchLocation: branchLocation ?? this.branchLocation,
    );
  }
}
