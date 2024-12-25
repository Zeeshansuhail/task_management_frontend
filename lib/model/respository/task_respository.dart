import 'package:task_management_frontend/model/service/api_service/task_service.dart';
import '../data_model/task/task_model.dart';

class TaskRepository {
  final TaskService _taskService;

  TaskRepository(this._taskService);

  // Fetch all tasks
  Future<TaskResponse> fetchTasks(String token, String status) async {
    final response = await _taskService.getTasks(token, status);
    return TaskResponse.fromJson(response);
  }

  // Create a new task, returns true if successful
  Future<bool> createTask(String token, Map<String, dynamic> taskData) async {
    final success = await _taskService.createTask(token, taskData);
    if (success['status_code'] == 201) {
      return true;
    }
    return false;
  }

  // Delete a new task, returns true if successful
  Future<bool> deleteTask(String token, int taskId) async {
    final success = await _taskService.deleteTask(token, taskId);
    if (success['status_code'] == 204) {
      return true;
    }
    return false;
  }

  // Update task working members, returns true if successful
  Future<bool> updateTaskWorkingMembers(
      String token, int taskId, List<int> workingMembers) async {
    final success = await _taskService.updateTaskWorkingMembers(
        token, taskId, workingMembers.join(','));
    if (success['status_code'] == 200) {
      return true;
    }
    return false;
  }

  // Update task status, returns true if successful
  Future<bool> updateTaskStatus(String token, int taskId, String status) async {
    final success = await _taskService.updateTaskStatus(token, taskId, status);
    if (success['status_code'] == 200) {
      return true;
    }
    return false;
  }

  // Update task progress, returns true if successful
  Future<bool> updateTaskProgress(
      String token, int taskId, int progress) async {
    final success =
        await _taskService.updateTaskProgress(token, taskId, progress);
    if (success['status_code'] == 200) {
      return true;
    }
    return false;
  }
}
