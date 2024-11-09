// home_bloc.dart
import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../model/data_model/task/task_model.dart';
import '../../model/data_model/weak/weak_mode.dart';
import '../../model/respository/task_respository.dart';


part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final TaskRepository taskRepository;
  final List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June', 
    'July', 'August', 'September', 'October', 'November', 'December'
  ];

  HomeBloc(this.taskRepository) : super(HomeInitial()) {
    on<LoadWeekData>(_onLoadWeekData);
    on<LoadTasks>(_onLoadTasks);
    add(const LoadTasks()); // Automatically fetch tasks on init
  }

  FutureOr<void> _onLoadTasks(LoadTasks event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final response = await taskRepository.fetchTasks('your-token');
      emit(HomeLoaded(tasks: response.taskData?? <TaskData>[], weakNames: []));
    } catch (error) {
      emit(HomeError("Failed to load tasks: $error"));
    }
  }

  FutureOr<void> _onLoadWeekData(LoadWeekData event, Emitter<HomeState> emit) {
    final weekData = getWeekData(event.month, event.year, event.weekNumber);
    if (weekData.isEmpty) {
      emit(const HomeError("No data available for the selected week."));
    } else {
      emit(HomeLoaded(tasks: [], weakNames: weekData));
    }
  }

  List<WeakName> getWeekData(String month, int year, int weekNumber) {
    int daysInMonth = getDaysInMonth(month, year);
    int startDay = (weekNumber - 1) * 7 + 1;
    if (startDay > daysInMonth) return [];
    int endDay = startDay + 6;
    endDay = endDay > daysInMonth ? daysInMonth : endDay;

    return List.generate(
      endDay - startDay + 1,
      (index) {
        DateTime date = DateTime(year, months.indexOf(month) + 1, startDay + index);
        return WeakName(
          name: 'Day ${index + 1}',
          date: date,
          isSelected: DateTime.now().day == date.day &&
              DateTime.now().month == date.month &&
              DateTime.now().year == date.year,
        );
      },
    );
  }

  int getDaysInMonth(String month, int year) {
    switch (month) {
      case 'January': case 'March': case 'May': case 'July':
      case 'August': case 'October': case 'December':
        return 31;
      case 'April': case 'June': case 'September': case 'November':
        return 30;
      case 'February':
        return (year % 4 == 0 && (year % 100 != 0 || year % 400 == 0)) ? 29 : 28;
      default:
        return 0;
    }
  }
}
