import 'package:freezed_annotation/freezed_annotation.dart';

part 'meeting_model.freezed.dart';
part 'meeting_model.g.dart';

@freezed
class MeetingResponse with _$MeetingResponse {
  const factory MeetingResponse({
    int? statusCode,
    String? detail,
    List<MeetingData>? meetingData,
  }) = _MeetingResponse;

  factory MeetingResponse.fromJson(Map<String, dynamic> json) =>
      _$MeetingResponseFromJson(json);
}

@freezed
class MeetingData with _$MeetingData {
  const factory MeetingData({
    int? meetingId,
    int? meetingUserId,
    String? meetingTitle,
    String? meetingDescription,
    DateTime? meetingStartDate,
    String? meetingStartTime,
    DateTime? meetingEndDate,
    String? meetingEndTime,
    String? meetingStatus,
    String? meetingInvitingMember,
    String? meetingRelated,
  }) = _MeetingData;

  factory MeetingData.fromJson(Map<String, dynamic> json) =>
      _$MeetingDataFromJson(json);
}
