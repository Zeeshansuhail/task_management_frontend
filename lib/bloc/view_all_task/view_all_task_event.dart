part of 'view_all_task_bloc.dart';

abstract class ViewAllTaskEvent extends Equatable {
  const ViewAllTaskEvent();

  @override
  List<Object> get props => [];
}

class LoadAllTasks extends ViewAllTaskEvent {
  final String taskStatus;
  const LoadAllTasks({required this.taskStatus});
}

class SwitchFilterEvent extends ViewAllTaskEvent {
  final String taskStatus;
  const SwitchFilterEvent({required this.taskStatus});
}
