part of 'view_all_task_bloc.dart';

abstract class ViewAllTaskState extends Equatable {
  final String taskStatus;

  const ViewAllTaskState({this.taskStatus = 'All'});

  @override
  List<Object> get props => [taskStatus];
}

class AllTaskInitial extends ViewAllTaskState {
  const AllTaskInitial() : super(taskStatus: 'All');
}

class AllTaskLoading extends ViewAllTaskState {
  const AllTaskLoading({required super.taskStatus});
}

class AllTaskLoaded extends ViewAllTaskState {
  final List<TaskData> tasks;
  const AllTaskLoaded({
    required super.taskStatus,
    this.tasks = const [],
  });

  @override
  List<Object> get props => [
        tasks,
      ];
}

class AllTaskError extends ViewAllTaskState {
  final String message;

  const AllTaskError({required this.message, required super.taskStatus});

  @override
  List<Object> get props => [message];
}

class SwitchFilterOption extends ViewAllTaskState {
  const SwitchFilterOption({required super.taskStatus});
}
