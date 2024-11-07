// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TaskResponseImpl _$$TaskResponseImplFromJson(Map<String, dynamic> json) =>
    _$TaskResponseImpl(
      statusCode: (json['statusCode'] as num?)?.toInt(),
      detail: json['detail'] as String?,
      taskData: (json['taskData'] as List<dynamic>?)
          ?.map((e) => TaskData.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TaskResponseImplToJson(_$TaskResponseImpl instance) =>
    <String, dynamic>{
      'statusCode': instance.statusCode,
      'detail': instance.detail,
      'taskData': instance.taskData,
    };

_$TaskDataImpl _$$TaskDataImplFromJson(Map<String, dynamic> json) =>
    _$TaskDataImpl(
      taskId: (json['taskId'] as num?)?.toInt(),
      userId: (json['userId'] as num?)?.toInt(),
      taskName: json['taskName'] as String?,
      taskStartDate: json['taskStartDate'] == null
          ? null
          : DateTime.parse(json['taskStartDate'] as String),
      taskEndDate: json['taskEndDate'] == null
          ? null
          : DateTime.parse(json['taskEndDate'] as String),
      taskDescription: json['taskDescription'] as String?,
      taskRelated: json['taskRelated'] as String?,
      taskPriority: json['taskPriority'] as String?,
      taskWorkingMembers: json['taskWorkingMembers'] as String?,
      taskStatus: json['taskStatus'] as String?,
      taskProgress: (json['taskProgress'] as num?)?.toInt(),
      subtasks: (json['subtasks'] as List<dynamic>?)
          ?.map((e) => SubTask.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TaskDataImplToJson(_$TaskDataImpl instance) =>
    <String, dynamic>{
      'taskId': instance.taskId,
      'userId': instance.userId,
      'taskName': instance.taskName,
      'taskStartDate': instance.taskStartDate?.toIso8601String(),
      'taskEndDate': instance.taskEndDate?.toIso8601String(),
      'taskDescription': instance.taskDescription,
      'taskRelated': instance.taskRelated,
      'taskPriority': instance.taskPriority,
      'taskWorkingMembers': instance.taskWorkingMembers,
      'taskStatus': instance.taskStatus,
      'taskProgress': instance.taskProgress,
      'subtasks': instance.subtasks,
    };

_$SubTaskImpl _$$SubTaskImplFromJson(Map<String, dynamic> json) =>
    _$SubTaskImpl(
      subId: (json['subId'] as num?)?.toInt(),
      taskId: (json['taskId'] as num?)?.toInt(),
      subTaskName: json['subTaskName'] as String?,
      isCheckedCompleted: json['isCheckedCompleted'] as bool?,
    );

Map<String, dynamic> _$$SubTaskImplToJson(_$SubTaskImpl instance) =>
    <String, dynamic>{
      'subId': instance.subId,
      'taskId': instance.taskId,
      'subTaskName': instance.subTaskName,
      'isCheckedCompleted': instance.isCheckedCompleted,
    };
