part of 'create_task_bloc.dart';

abstract class CreateTaskEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class CreateTaskSubmitted extends CreateTaskEvent {
  final TaskData task;

  CreateTaskSubmitted(this.task);

  @override
  List<Object?> get props => [task];
}

class ToggleAlertTask extends CreateTaskEvent {
  final bool isAlertTask;

  ToggleAlertTask(this.isAlertTask);
}
