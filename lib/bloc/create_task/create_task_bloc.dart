import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/respository/task_respository.dart';

import '../../model/data_model/task/task_model.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';

part 'create_task_event.dart';
part 'create_task_state.dart';

class CreateTaskBloc extends Bloc<CreateTaskEvent, CreateTaskState> {
  final TaskRepository taskRepository;
  final SharedPrefService sharedPrefService;
  CreateTaskBloc(this.taskRepository, this.sharedPrefService)
      : super(const CreateTaskInitial()) {
    on<CreateTaskSubmitted>(_onTaskSubmitted);
    on<ToggleAlertTask>(_onToggleAlertTask);
  }

  void _onTaskSubmitted(
      CreateTaskSubmitted event, Emitter<CreateTaskState> emit) async {
    emit(CreateTaskLoading(isAlertTask: state.isAlertTask));

    try {
      final taskInput = {
        'user_id': event.task.user_id ?? 0,
        'task_name': event.task.task_name.toString(),
        'task_start_date': DateFormat('yyyy-MM-dd')
            .format(event.task.task_start_date ?? DateTime.now()),
        'task_end_date': DateFormat('yyyy-MM-dd')
            .format(event.task.task_end_date ?? DateTime.now()),
        'task_description': event.task.task_description,
        'task_related': event.task.task_related,
        'task_priority': event.task.task_priority,
        'task_working_members':
            (event.task.task_working_members?.isNotEmpty ?? false)
                ? event.task.task_working_members?.join(',')
                : event.task.user_id.toString(),
        'task_status': event.task.task_status,
        'task_progress': event.task.task_progress
      };

      // Simulate API call or task creation logic
      final token = await sharedPrefService.getAccessToken();
      final success =
          await taskRepository.createTask(token.toString(), taskInput);
      if (success) {
        emit(CreateTaskSuccess(event.task, isAlertTask: state.isAlertTask));
      } else {
        emit(CreateTaskFailure(
            error: "Failed to create task", isAlertTask: state.isAlertTask));
      }
    } catch (e) {
      emit(CreateTaskFailure(
          error: "Failed to create task $e", isAlertTask: state.isAlertTask));
    }
  }

  void _onToggleAlertTask(
      ToggleAlertTask event, Emitter<CreateTaskState> emit) {
    emit(TaskAlertToggled(isAlertTask: !state.isAlertTask));
  }
}
