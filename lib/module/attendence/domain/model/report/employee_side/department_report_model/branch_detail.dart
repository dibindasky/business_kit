import 'package:json_annotation/json_annotation.dart';

part 'branch_detail.g.dart';

@JsonSerializable()
class BranchDetail {
  @JsonKey(name: '_id')
  String? id;
  // @JsonKey(name: 'branch_location')
  // dynamic branchLocation;
  @JsonKey(name: 'branch_address')
  String? branchAddress;

  BranchDetail({this.id, this.branchAddress});

  factory BranchDetail.fromJson(Map<String, dynamic> json) {
    return _$BranchDetailFromJson(json);
  }

  Map<String, dynamic> toJson() => _$BranchDetailToJson(this);

  BranchDetail copyWith({
    String? id,
    dynamic branchLocation,
    String? branchAddress,
  }) {
    return BranchDetail(
      id: id ?? this.id,
      // branchLocation: branchLocation ?? this.branchLocation,
      branchAddress: branchAddress ?? this.branchAddress,
    );
  }
}
