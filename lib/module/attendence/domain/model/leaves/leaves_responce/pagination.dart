import 'package:json_annotation/json_annotation.dart';

part 'pagination.g.dart';

@JsonSerializable()
class Pagination {
  int? page;
  @JsonKey(name: 'page_size')
  int? pageSize;
  @JsonKey(name: 'total_count')
  int? totalCount;
  @JsonKey(name: 'has_more')
  bool? hasMore;

  Pagination({this.page, this.pageSize, this.totalCount, this.hasMore});

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return _$PaginationFromJson(json);
  }

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}
