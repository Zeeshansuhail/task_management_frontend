// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'meeting_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeetingResponseImpl _$$MeetingResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$MeetingResponseImpl(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      detail: json['detail'] as String?,
      meetingData: (json['meetingData'] as List<dynamic>?)
          ?.map((e) => MeetingData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$MeetingResponseImplToJson(
        _$MeetingResponseImpl instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'detail': instance.detail,
      'meetingData': instance.meetingData,
    };

_$MeetingDataImpl _$$MeetingDataImplFromJson(Map<String, dynamic> json) =>
    _$MeetingDataImpl(
      meetingId: (json['meetingId'] as num?)?.toInt(),
      meetingUserId: (json['meetingUserId'] as num?)?.toInt(),
      meetingTitle: json['meetingTitle'] as String?,
      meetingDescription: json['meetingDescription'] as String?,
      meetingStartDate: json['meetingStartDate'] == null
          ? null
          : DateTime.parse(json['meetingStartDate'] as String),
      meetingStartTime: json['meetingStartTime'] as String?,
      meetingEndDate: json['meetingEndDate'] == null
          ? null
          : DateTime.parse(json['meetingEndDate'] as String),
      meetingEndTime: json['meetingEndTime'] as String?,
      meetingStatus: json['meetingStatus'] as String?,
      meetingInvitingMember: json['meetingInvitingMember'] as String?,
      meetingRelated: json['meetingRelated'] as String?,
    );

Map<String, dynamic> _$$MeetingDataImplToJson(_$MeetingDataImpl instance) =>
    <String, dynamic>{
      'meetingId': instance.meetingId,
      'meetingUserId': instance.meetingUserId,
      'meetingTitle': instance.meetingTitle,
      'meetingDescription': instance.meetingDescription,
      'meetingStartDate': instance.meetingStartDate?.toIso8601String(),
      'meetingStartTime': instance.meetingStartTime,
      'meetingEndDate': instance.meetingEndDate?.toIso8601String(),
      'meetingEndTime': instance.meetingEndTime,
      'meetingStatus': instance.meetingStatus,
      'meetingInvitingMember': instance.meetingInvitingMember,
      'meetingRelated': instance.meetingRelated,
    };
