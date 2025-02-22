import 'package:json_annotation/json_annotation.dart';

import 'task.dart';

part 'self_to_others_type_responce.g.dart';

@JsonSerializable()
class SelfToOthersTypeResponce {
  @JsonKey(name: 'data')
  List<Task>? data;
  @JsonKey(name: 'current_page')
  int? currentPage;
  @JsonKey(name: 'page_size')
  int? pageSize;
  @JsonKey(name: 'has_more')
  bool? hasMore;

  SelfToOthersTypeResponce(
      {this.data, this.currentPage, this.hasMore, this.pageSize});

  factory SelfToOthersTypeResponce.fromJson(Map<String, dynamic> json) =>
      _$SelfToOthersTypeResponceFromJson(json);

  factory SelfToOthersTypeResponce.fromJsonWithCreatorCheck(
      Map<String, dynamic> json,
      [String? uid]) {
    // return _$SelfToOthersTypeResponceFromJson(json);
    return SelfToOthersTypeResponce(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              Task.fromJsonWithCreatorCheck(e as Map<String, dynamic>, uid))
          .toList(),
      currentPage: json['current_page'] as int?,
      hasMore: json['has_more'] as bool?,
      pageSize: json['page_size'] as int?,
    );
  }

  Map<String, dynamic> toJson() => _$SelfToOthersTypeResponceToJson(this);
}
