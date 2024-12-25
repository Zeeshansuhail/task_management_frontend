// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskResponseImpl _$$TaskResponseImplFromJson(Map<String, dynamic> json) =>
    _$TaskResponseImpl(
      status_code: (json['status_code'] as num?)?.toInt(),
      detail: json['detail'] as String?,
      task_data: (json['task_data'] as List<dynamic>?)
          ?.map((e) => TaskData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TaskResponseImplToJson(_$TaskResponseImpl instance) =>
    <String, dynamic>{
      'status_code': instance.status_code,
      'detail': instance.detail,
      'task_data': instance.task_data,
    };

_$TaskDataImpl _$$TaskDataImplFromJson(Map<String, dynamic> json) =>
    _$TaskDataImpl(
      task_id: (json['task_id'] as num?)?.toInt(),
      user_id: (json['user_id'] as num?)?.toInt(),
      task_name: json['task_name'] as String?,
      task_start_date: json['task_start_date'] == null
          ? null
          : DateTime.parse(json['task_start_date'] as String),
      task_end_date: json['task_end_date'] == null
          ? null
          : DateTime.parse(json['task_end_date'] as String),
      task_description: json['task_description'] as String?,
      task_related: json['task_related'] as String?,
      task_priority: json['task_priority'] as String?,
      task_working_members: (json['task_working_members'] as List<dynamic>?)
          ?.map((e) => User.fromJson(e as Map<String, dynamic>))
          .toList(),
      task_status: json['task_status'] as String?,
      task_progress: (json['task_progress'] as num?)?.toInt(),
      alertEnabled: json['alertEnabled'] as bool? ?? false,
      subtasks: (json['subtasks'] as List<dynamic>?)
          ?.map((e) => SubTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TaskDataImplToJson(_$TaskDataImpl instance) =>
    <String, dynamic>{
      'task_id': instance.task_id,
      'user_id': instance.user_id,
      'task_name': instance.task_name,
      'task_start_date': instance.task_start_date?.toIso8601String(),
      'task_end_date': instance.task_end_date?.toIso8601String(),
      'task_description': instance.task_description,
      'task_related': instance.task_related,
      'task_priority': instance.task_priority,
      'task_working_members': instance.task_working_members,
      'task_status': instance.task_status,
      'task_progress': instance.task_progress,
      'alertEnabled': instance.alertEnabled,
      'subtasks': instance.subtasks,
    };

_$SubTaskImpl _$$SubTaskImplFromJson(Map<String, dynamic> json) =>
    _$SubTaskImpl(
      sub_id: (json['sub_id'] as num?)?.toInt(),
      task_id: (json['task_id'] as num?)?.toInt(),
      sub_task_name: json['sub_task_name'] as String?,
      is_checked_completed: json['is_checked_completed'] as bool?,
    );

Map<String, dynamic> _$$SubTaskImplToJson(_$SubTaskImpl instance) =>
    <String, dynamic>{
      'sub_id': instance.sub_id,
      'task_id': instance.task_id,
      'sub_task_name': instance.sub_task_name,
      'is_checked_completed': instance.is_checked_completed,
    };
