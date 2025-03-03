import 'package:bizkit/module/task/domain/model/task/self_to_others_type_responce/task.dart';
import 'package:json_annotation/json_annotation.dart';

part 'filter_by_deadline_responce.g.dart';

@JsonSerializable()
class FilterByDeadlineResponce {
  @JsonKey(name: 'data')
  List<Task>? data;
  @JsonKey(name: 'current_page')
  int? currentPage;
  @JsonKey(name: 'page_size')
  int? pageSize;
  @JsonKey(name: 'has_more')
  bool? hasMore;

  FilterByDeadlineResponce(
      {this.data, this.currentPage, this.hasMore, this.pageSize});

  factory FilterByDeadlineResponce.fromJson(Map<String, dynamic> json) =>
      _$FilterByDeadlineResponceFromJson(json);

  factory FilterByDeadlineResponce.fromJsonCheckCreator(
      Map<String, dynamic> json,
      [String? uid]) {
    return FilterByDeadlineResponce(
      data: (json['data'] as List<dynamic>?)
          ?.map((e) =>
              Task.fromJsonWithCreatorCheck(e as Map<String, dynamic>, uid))
          .toList(),
      currentPage: json['current_page'] as int?,
      hasMore: json['has_more'] as bool?,
      pageSize: json['page_size'] as int?,
    );
  }

  Map<String, dynamic> toJson() => _$FilterByDeadlineResponceToJson(this);
}
