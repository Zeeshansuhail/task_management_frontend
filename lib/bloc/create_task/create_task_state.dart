part of 'create_task_bloc.dart';

abstract class CreateTaskState extends Equatable {
  final bool isAlertTask;

  const CreateTaskState({this.isAlertTask = false});
  @override
  List<Object?> get props => [];
}

class CreateTaskInitial extends CreateTaskState {
  const CreateTaskInitial() : super(isAlertTask: false);
}

class CreateTaskLoading extends CreateTaskState {
  const CreateTaskLoading({required super.isAlertTask});
}

class CreateTaskSuccess extends CreateTaskState {
  final TaskData task;

  const CreateTaskSuccess(this.task, {required super.isAlertTask});

  @override
  List<Object?> get props => [task];
}

class CreateTaskFailure extends CreateTaskState {
  final String error;

  const CreateTaskFailure({required this.error, super.isAlertTask});

  @override
  List<Object?> get props => [error];
}

class TaskAlertToggled extends CreateTaskState {
  const TaskAlertToggled({required super.isAlertTask});
}
