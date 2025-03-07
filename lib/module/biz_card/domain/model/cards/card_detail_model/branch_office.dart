import 'package:json_annotation/json_annotation.dart';

part 'branch_office.g.dart';

@JsonSerializable()
class BranchOffice {
  @JsonKey(name: 'branch_location')
  String? branchLocation;
  @JsonKey(name: 'branch_address')
  String? branchAddress;
  @JsonKey(name: 'branch_contact_number')
  List<String>? branchContactNumber;
  @JsonKey(name: 'branch_contact_person')
  String? branchContactPerson;
  @JsonKey(name: '_id')
  String? id;

  BranchOffice({
    this.branchLocation,
    this.branchAddress,
    this.branchContactNumber,
    this.branchContactPerson,
    this.id,
  });

  factory BranchOffice.fromJson(Map<String, dynamic> json) {
    // return _$BranchOfficeFromJson(json);
    List<String> branchContactNumber = [];
    try {
      branchContactNumber = (json['branch_contact_number'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          <String>[];
    } catch (e) {
      var ph = json['branch_contact_number'] as String?;
      if (ph != null) {
        branchContactNumber.add(ph);
      }
    }
    return BranchOffice(
      branchLocation: json['branch_location'],
      branchAddress: json['branch_address'],
      branchContactNumber: branchContactNumber,
      branchContactPerson: json['branch_contact_person'],
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() => _$BranchOfficeToJson(this);
}
