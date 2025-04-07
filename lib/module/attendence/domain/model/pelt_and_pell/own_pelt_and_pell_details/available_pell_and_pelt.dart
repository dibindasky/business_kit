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
  @JsonKey(name: 'location_coordinates')
  List<double>? locationCoordinates;
  @JsonKey(name: 'from_date')
  String? fromDate;
  @JsonKey(name: 'to_date')
  String? toDate;
  @JsonKey(name: 'top_priority')
  bool? topPriority;
  @JsonKey(name: '_id')
  String? id;

  AvailablePellAndPelt({
    this.shift,
    this.loginTime,
    this.logoutTime,
    this.bufferTime,
    this.workMode,
    this.isDefault,
    this.locationCoordinates,
    this.fromDate,
    this.toDate,
    this.topPriority,
    this.id,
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
          ?.map((e) => double.tryParse(e.toString()) ?? 00.00)
          .toList(),
      fromDate: json['from_date'] as String?,
      toDate: json['to_date'] as String?,
      topPriority: json['top_priority'] as bool?,
      id: json['_id'] as String?,
    );
  }

  bool isExpiredAvailblePellAndPelt() {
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

  Map<String, dynamic> toJson() => _$AvailablePellAndPeltToJson(this);
}
