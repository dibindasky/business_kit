import 'package:json_annotation/json_annotation.dart';

part 'access.g.dart';

@JsonSerializable()
class Access {
  @JsonKey(name: '_id')
  String? id;
  String? access;
  List<String>? permissions;
  @JsonKey(name: 'comes_under')
  String? comesUnder;

  Access({this.id, this.access, this.permissions, this.comesUnder});

  factory Access.fromJson(Map<String, dynamic> json,
      {bool fromLocalDb = false}) {
    // return _$AccessFromJson(json);
    return Access(
      id: json['_id'] as String?,
      access: json['access'] as String?,
      permissions: fromLocalDb
          ? (((json['permissions'] as String?) ?? '')
              .split(',')
              .where((m) => m != '')
              .map((e) => e.trim())
              .toList())
          : (json['permissions'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList(),
      comesUnder: json['comes_under'] as String?,
    );
  }

  Map<String, dynamic> toJson() => _$AccessToJson(this);

  Access copyWith({
    String? id,
    String? access,
    List<String>? permissions,
    String? comesUnder,
  }) {
    return Access(
      id: id ?? this.id,
      access: access ?? this.access,
      permissions: permissions ?? this.permissions,
      comesUnder: comesUnder ?? this.comesUnder,
    );
  }

  static const String colLocalId = 'Local_id';
  static const String colId = '_id';
  static const String colCurrentUserId = 'current_user_id';
  static const String colAccess = 'access';
  static const String colPermissions = 'permissions';
  static const String colComesUnder = 'comes_under';

  // access strings
  static const String employeeManagement = 'employee management';
  static const String ruleManagement = 'rules management';
  static const String teamManagement = 'team management';
  static const String hierarchyManagement = 'hierarchy management';
  static const String departmentManagement = 'department management';
  static const String designationManagement = 'designation management';
  static const String companyDetailsManagement = 'company details management';
  static const String employeeCardManagement = 'employee card';
  static const String taskManagement = 'task management';
  static const String quickTaskManagement = 'quick task management';
  static const String taskReportManagement = 'task report management';
  static const String chatManagement = 'chat management';
  static const String pellAndPeltManagement = 'pell and pelt management';
  static const String timeManagement = 'time management';
  static const String holidayManagement = 'holiday management';
  static const String leaveManagement = 'leave management';
  static const String reportManagement = 'report management';
  static const String hierarchyAdminManagement = 'hierarchy management';
}
