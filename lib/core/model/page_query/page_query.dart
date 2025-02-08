import 'package:json_annotation/json_annotation.dart';

part 'page_query.g.dart';

@JsonSerializable()
class PageQuery {
  int? page;
  @JsonKey(name: 'page_size')
  int? pageSize;
  String? search;

  PageQuery({this.page, this.search, this.pageSize});

  factory PageQuery.fromJson(Map<String, dynamic> json) {
    return _$PageQueryFromJson(json);
  }

  Map<String, dynamic> toJson() {
    // return _$PageQueryToJson(this);
    Map<String, dynamic> map = {};
    if (page != null) map['page'] = page;
    if (pageSize != null) map['page_size'] = pageSize;
    if (search?.isEmpty ?? false) map['search'] = search;
    return map;
  }
}
