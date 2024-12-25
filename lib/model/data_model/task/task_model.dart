import 'package:freezed_annotation/freezed_annotation.dart';

import '../user/user_model.dart';

part 'task_model.freezed.dart';
part 'task_model.g.dart';

@freezed
class TaskResponse with _$TaskResponse {
  const factory TaskResponse({
    int? status_code,
    String? detail,
    List<TaskData>? task_data,
  }) = _TaskResponse;

  factory TaskResponse.fromJson(Map<String, dynamic> json) =>
      _$TaskResponseFromJson(json);
}

@freezed
class TaskData with _$TaskData {
  const factory TaskData({
    int? task_id,
    int? user_id,
    String? task_name,
    DateTime? task_start_date,
    DateTime? task_end_date,
    String? task_description,
    String? task_related,
    String? task_priority,
    List<User>? task_working_members,
    String? task_status,
    int? task_progress,
    @Default(false) bool alertEnabled,
    List<SubTask>? subtasks,
  }) = _TaskData;

  factory TaskData.fromJson(Map<String, dynamic> json) =>
      _$TaskDataFromJson(json);
}

@freezed
class SubTask with _$SubTask {
  const factory SubTask({
    int? sub_id,
    int? task_id,
    String? sub_task_name,
    bool? is_checked_completed,
  }) = _SubTask;

  factory SubTask.fromJson(Map<String, dynamic> json) =>
      _$SubTaskFromJson(json);
}

