import 'package:bizkit/utils/intl/intl_date_formater.dart';
import 'package:json_annotation/json_annotation.dart';

part 'available_pell_and_pelt.g.dart';

@JsonSerializable()
class AvailablePellAndPelt {
  String? shift;
  @JsonKey(name: 'login_time')
  String? loginTime;
  @JsonKey(name: 'logout_time')
  String? logoutTime;
  @JsonKey(name: 'buffer_time')
  String? bufferTime;
  @JsonKey(name: 'work_mode')
  String? workMode;
  @JsonKey(name: 'is_default')
  bool? isDefault;
  @JsonKey(name: 'temporay_details')
  bool? temporayDetails;
  @JsonKey(name: 'requested_details')
  bool? requestedDetails;
  @JsonKey(name: 'location_coordinates')
  List<String>? locationCoordinates;
  @JsonKey(name: '_id')
  String? id;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'top_priority')
  bool? topPriority;
  @JsonKey(name: 'location_required')
  bool? locationRequired;
  @JsonKey(name: 'expected_location_string')
  String? expectedLocationString;

  AvailablePellAndPelt({
    this.shift,
    this.loginTime,
    this.logoutTime,
    this.bufferTime,
    this.workMode,
    this.isDefault,
    this.temporayDetails,
    this.requestedDetails,
    this.locationCoordinates,
    this.id,
    this.fromDate,
    this.toDate,
    this.topPriority,
    this.locationRequired,
    this.expectedLocationString,
  });

  factory AvailablePellAndPelt.fromJson(Map<String, dynamic> json) {
    // return _$AvailablePellAndPeltFromJson(json);
    return AvailablePellAndPelt(
      shift: json['shift'] as String?,
      loginTime:
          DateTimeFormater.convertHHMMutcToLocal(json['login_time'] as String?),
      logoutTime: DateTimeFormater.convertHHMMutcToLocal(
          json['logout_time'] as String?),
      bufferTime: json['buffer_time'] as String?,
      workMode: json['work_mode'] as String?,
      isDefault: json['is_default'] as bool?,
      locationCoordinates: (json['location_coordinates'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      id: json['_id'] as String?,
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      topPriority: json['top_priority'] as bool?,
      locationRequired: json['location_required'] as bool?,
      expectedLocationString: json['expected_location_string'] as String?,
    );
  }

  Map<String, dynamic> toJson() => _$AvailablePellAndPeltToJson(this);

  AvailablePellAndPelt copyWith({
    String? shift,
    String? loginTime,
    String? logoutTime,
    String? bufferTime,
    String? workMode,
    bool? isDefault,
    List<String>? locationCoordinates,
    String? id,
    String? fromDate,
    String? toDate,
    bool? topPriority,
    bool? locationRequired,
    String? expectedLocationString,
  }) {
    return AvailablePellAndPelt(
      shift: shift ?? this.shift,
      loginTime: loginTime ?? this.loginTime,
      logoutTime: logoutTime ?? this.logoutTime,
      bufferTime: bufferTime ?? this.bufferTime,
      workMode: workMode ?? this.workMode,
      isDefault: isDefault ?? this.isDefault,
      locationCoordinates: locationCoordinates ?? this.locationCoordinates,
      id: id ?? this.id,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      topPriority: topPriority ?? this.topPriority,
      locationRequired: locationRequired ?? this.locationRequired,
      expectedLocationString:
          expectedLocationString ?? this.expectedLocationString,
    );
  }

  bool isExpiredMsPellAndPelt() {
    final data = DateTime.tryParse(toDate ?? '');
    if (data == null) {
      return false;
    }
    if (DateTime.now().isAfter(data)) {
      return true;
    } else {
      return false;
    }
  }
}
