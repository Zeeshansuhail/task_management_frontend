import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../model/data_model/task/task_model.dart';
import '../../model/respository/task_respository.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';

part 'view_all_task_event.dart';
part 'view_all_task_state.dart';

class ViewAllTaskBloc extends Bloc<ViewAllTaskEvent, ViewAllTaskState> {
  final TaskRepository taskRepository;
  final SharedPrefService sharedPrefService;

  ViewAllTaskBloc(this.taskRepository, this.sharedPrefService)
      : super(const AllTaskInitial()) {
    on<LoadAllTasks>(_onFilterTask);
    on<SwitchFilterEvent>(_onSwitchFilter);

    add(LoadAllTasks(taskStatus: state.taskStatus));
  }

  FutureOr<void> _onFilterTask(
      LoadAllTasks event, Emitter<ViewAllTaskState> emit) async {
    emit(AllTaskLoading(taskStatus: event.taskStatus));
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await taskRepository.fetchTasks(token.toString(), event.taskStatus);
      final allTaskData = response.task_data ?? [];
      emit(AllTaskLoaded(tasks: allTaskData, taskStatus: event.taskStatus));
    } catch (error) {
      emit(AllTaskError(
          message: "Failed to load tasks: $error",
          taskStatus: state.taskStatus));
    }
  }

  FutureOr<void> _onSwitchFilter(
      SwitchFilterEvent event, Emitter<ViewAllTaskState> emit) {
    emit(SwitchFilterOption(taskStatus: event.taskStatus));
  }
}
