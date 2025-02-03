import 'package:json_annotation/json_annotation.dart';

part 'business_detial_initial.g.dart';

@JsonSerializable()
class BusinessDetialInitial {
  @JsonKey(name: 'business_name')
  String? businessName;
  @JsonKey(name: 'company_name')
  String? companyName;
  @JsonKey(name: 'business_email')
  String? businessEmail;
  @JsonKey(name: 'business_phone')
  List<String>? bussinessPhone;
  @JsonKey(name: 'business_website')
  String? websiteLink;
  @JsonKey(name: 'business_details_id')
  String? businessDetailsId;
  @JsonKey(name: 'company_story')
  String? companyStory;
  @JsonKey(name: 'business_category')
  String? businessCategory; // New field
  @JsonKey(name: 'designation')
  String? designation; // New field

  BusinessDetialInitial({
    this.websiteLink,
    this.businessName,
    this.businessEmail,
    this.bussinessPhone,
    this.businessDetailsId,
    this.companyName,
    this.companyStory,
    this.businessCategory, // Initialize new field
    this.designation, // Initialize new field
  });

  factory BusinessDetialInitial.fromJson(Map<String, dynamic> json) {
    return _$BusinessDetialInitialFromJson(json);
  }

  Map<String, dynamic> toJson() {
    // return _$BusinessDetialInitialToJson(this);
    final Map<String, dynamic> json = {};

    if (businessName != null) {
      json['business_name'] = businessName;
    }
    if (companyName != null) {
      json['company_name'] = companyName;
    }
    if (businessEmail != null) {
      json['business_email'] = businessEmail;
    }
    if (bussinessPhone != null) {
      json['business_phone'] = bussinessPhone;
    }
    if (websiteLink != null) {
      json['business_website'] = websiteLink;
    }
    if (businessDetailsId != null) {
      json['business_details_id'] = businessDetailsId;
    }
    if (companyStory != null) {
      json['company_story'] = companyStory;
    }
    if (businessCategory != null) {
      json['business_category'] = businessCategory;
    }
    if (designation != null) {
      json['designation'] = designation;
    }

    return json;
  }
}
