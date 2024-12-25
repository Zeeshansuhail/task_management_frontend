import 'package:flutter/material.dart';
import 'package:task_management_frontend/bloc/create_task/create_task_bloc.dart';
import 'package:task_management_frontend/model/data_model/task/task_model.dart';

class CreateTaskViewModel {
  TaskData currentTask =
      const TaskData(task_priority: 'Low', alertEnabled: false);

  String? nameError;
  String? startDateError;
  String? endDateError;
  String? priorityError;

  final taskNameController = TextEditingController();
  final taskDescriptionController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final taskTagsController = TextEditingController();
  final taskRelatedStuffController = TextEditingController();
  final priorityController = TextEditingController(text: 'High');
  bool isAlterTask = false;

  // // Validation Methods
  // bool validate() {
  //   bool isValid = true;

  //   // Validate Task Name
  //   nameError =
  //       validateText(currentTask.task_name.toString(), fieldName: 'Task name');
  //   if (nameError != null) isValid = false;

  //   // Validate Start Date and End Date
  //   startDateError =
  //       validateDate(currentTask.task_start_date, fieldName: 'Start date');
  //   endDateError =
  //       validateDate(currentTask.task_end_date, fieldName: 'End date');
  //   if (startDateError != null || endDateError != null) isValid = false;

  //   // Validate Priority
  //   priorityError = validatePriority(currentTask.task_priority);
  //   if (priorityError != null) isValid = false;

  //   return isValid;
  // }

  String? validateText(String value, {String fieldName = 'This field'}) {
    if (value.isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }

  String? validateDate(String? date, {String fieldName = 'Date'}) {
    if (date == null) {
      return '$fieldName is required';
    }
    return null;
  }

  String? validatePriority(String? priority) {
    if (priority == null || priority.isEmpty) {
      return 'Please select a priority';
    }
    return null;
  }


  void dispose() {
    taskNameController.dispose();
    taskDescriptionController.dispose();
  }

  void toggleAlertTask(CreateTaskBloc createTaskBloc, bool isAlertTask) {
    createTaskBloc.add(ToggleAlertTask(isAlertTask));
  }

  bool validateInput() {
    return validateText(taskNameController.text) == null &&
        validateDate(startDateController.text) == null &&
        validateDate(endDateController.text) == null &&
        validatePriority(priorityController.text) == null;
  }

  void submitCreateTask(CreateTaskBloc createTaskBloc, int userID) {
    if (validateInput()) {
      final task = TaskData(
          task_id: 1,
          user_id: userID,
          task_name: taskNameController.text.trim(),
          task_start_date: DateTime.parse(startDateController.text.trim()),
          task_end_date: DateTime.parse(endDateController.text.trim()),
          task_description: taskDescriptionController.text.trim(),
          task_related: taskRelatedStuffController.text.trim(),
          task_priority: priorityController.text.trim(),
          task_working_members: [],
          task_status: 'In Progress',
          task_progress: 0,
          alertEnabled: true,
          subtasks: []);
      createTaskBloc.add(CreateTaskSubmitted(task));
    }
  }
}
