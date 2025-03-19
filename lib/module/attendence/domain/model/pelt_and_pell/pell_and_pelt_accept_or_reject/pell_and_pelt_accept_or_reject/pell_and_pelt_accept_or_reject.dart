import 'package:json_annotation/json_annotation.dart';

part 'pell_and_pelt_accept_or_reject.g.dart';

@JsonSerializable()
class PellAndPeltAcceptOrReject {
	@JsonKey(name: 'request_id') 
	String? requestId;
	String? status;
	@JsonKey(name: 'buffer_time') 
	String? bufferTime;

	PellAndPeltAcceptOrReject({this.requestId, this.status, this.bufferTime});

	factory PellAndPeltAcceptOrReject.fromJson(Map<String, dynamic> json) {
		return _$PellAndPeltAcceptOrRejectFromJson(json);
	}

	Map<String, dynamic> toJson() => _$PellAndPeltAcceptOrRejectToJson(this);

	PellAndPeltAcceptOrReject copyWith({
		String? requestId,
		String? status,
		String? bufferTime,
	}) {
		return PellAndPeltAcceptOrReject(
			requestId: requestId ?? this.requestId,
			status: status ?? this.status,
			bufferTime: bufferTime ?? this.bufferTime,
		);
	}
}
