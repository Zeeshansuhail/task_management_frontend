import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskResponse with _$TaskResponse {
  const factory TaskResponse({
    int? statusCode,
    String? detail,
    List<TaskData>? taskData,
  }) = _TaskResponse;

  factory TaskResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskResponseFromJson(json);
}

@freezed
class TaskData with _$TaskData {
  const factory TaskData({
    int? taskId,
    int? userId,
    String? taskName,
    DateTime? taskStartDate,
    DateTime? taskEndDate,
    String? taskDescription,
    String? taskRelated,
    String? taskPriority,
    String? taskWorkingMembers,
    String? taskStatus,
    int? taskProgress,
    List<SubTask>? subtasks,
  }) = _TaskData;

  factory TaskData.fromJson(Map<String, dynamic> json) => _$TaskDataFromJson(json);
}

@freezed
class SubTask with _$SubTask {
  const factory SubTask({
    int? subId,
    int? taskId,
    String? subTaskName,
    bool? isCheckedCompleted,
  }) = _SubTask;

  factory SubTask.fromJson(Map<String, dynamic> json) => _$SubTaskFromJson(json);
}