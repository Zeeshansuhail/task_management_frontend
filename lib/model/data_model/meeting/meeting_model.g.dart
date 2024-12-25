// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeetingResponseImpl _$$MeetingResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MeetingResponseImpl(
      status_code: (json['status_code'] as num?)?.toInt(),
      detail: json['detail'] as String?,
      meeting_data: (json['meeting_data'] as List<dynamic>?)
          ?.map((e) => MeetingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MeetingResponseImplToJson(
        _$MeetingResponseImpl instance) =>
    <String, dynamic>{
      'status_code': instance.status_code,
      'detail': instance.detail,
      'meeting_data': instance.meeting_data,
    };

_$MeetingDataImpl _$$MeetingDataImplFromJson(Map<String, dynamic> json) =>
    _$MeetingDataImpl(
      meeting_id: (json['meeting_id'] as num?)?.toInt(),
      meeting_user_id: (json['meeting_user_id'] as num?)?.toInt(),
      meeting_title: json['meeting_title'] as String?,
      meeting_description: json['meeting_description'] as String?,
      meeting_start_date: json['meeting_start_date'] == null
          ? null
          : DateTime.parse(json['meeting_start_date'] as String),
      meeting_start_time: json['meeting_start_time'] as String?,
      meeting_end_date: json['meeting_end_date'] == null
          ? null
          : DateTime.parse(json['meeting_end_date'] as String),
      meeting_end_time: json['meeting_end_time'] as String?,
      meeting_status: json['meeting_status'] as String?,
      meeting_inviting_member:
          (json['meeting_inviting_member'] as List<dynamic>?)
              ?.map((e) => User.fromJson(e as Map<String, dynamic>))
              .toList(),
      meeting_related: json['meeting_related'] as String?,
      meeting_link: json['meeting_link'] as String?,
    );

Map<String, dynamic> _$$MeetingDataImplToJson(_$MeetingDataImpl instance) =>
    <String, dynamic>{
      'meeting_id': instance.meeting_id,
      'meeting_user_id': instance.meeting_user_id,
      'meeting_title': instance.meeting_title,
      'meeting_description': instance.meeting_description,
      'meeting_start_date': instance.meeting_start_date?.toIso8601String(),
      'meeting_start_time': instance.meeting_start_time,
      'meeting_end_date': instance.meeting_end_date?.toIso8601String(),
      'meeting_end_time': instance.meeting_end_time,
      'meeting_status': instance.meeting_status,
      'meeting_inviting_member': instance.meeting_inviting_member,
      'meeting_related': instance.meeting_related,
      'meeting_link': instance.meeting_link,
    };
