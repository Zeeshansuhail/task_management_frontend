// home_state.dart
part of 'home_bloc.dart';

abstract class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<TaskData> tasks;
  final List<WeakName> weakNames;

  const HomeLoaded({
    required this.tasks,
    required this.weakNames,
  });

  @override
  List<Object> get props => [tasks, weakNames];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
