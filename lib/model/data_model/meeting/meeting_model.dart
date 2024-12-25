import 'package:freezed_annotation/freezed_annotation.dart';

import '../user/user_model.dart';

part 'meeting_model.freezed.dart';
part 'meeting_model.g.dart';

@freezed
class MeetingResponse with _$MeetingResponse {
  const factory MeetingResponse({
    int? status_code,
    String? detail,
    List<MeetingData>? meeting_data,
  }) = _MeetingResponse;

  factory MeetingResponse.fromJson(Map<String, dynamic> json) =>
      _$MeetingResponseFromJson(json);
}

@freezed
class MeetingData with _$MeetingData {
  const factory MeetingData({
    int? meeting_id,
    int? meeting_user_id,
    String? meeting_title,
    String? meeting_description,
    DateTime? meeting_start_date,
    String? meeting_start_time,
    DateTime? meeting_end_date,
    String? meeting_end_time,
    String? meeting_status,
    List<User>? meeting_inviting_member,
    String? meeting_related,
    String? meeting_link,
  }) = _MeetingData;

  factory MeetingData.fromJson(Map<String, dynamic> json) =>
      _$MeetingDataFromJson(json);
}
