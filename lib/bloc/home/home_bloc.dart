import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../model/data_model/weak/weak_mode.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  HomeBloc() : super(HomeInitial()) {
    on<LoadWeekData>(_onLoadWeekData);

    // Initialize with current week's data
    add(LoadWeekData(
      month: months[DateTime.now().month - 1],
      year: DateTime.now().year,
      weekNumber: _getCurrentWeekNumber(),
    ));
  }

  // Helper to calculate days in a given month, with leap year support
  int getDaysInMonth(String month, int year) {
    switch (month) {
      case 'January':
      case 'March':
      case 'May':
      case 'July':
      case 'August':
      case 'October':
      case 'December':
        return 31;
      case 'April':
      case 'June':
      case 'September':
      case 'November':
        return 30;
      case 'February':
        return (year % 4 == 0 && (year % 100 != 0 || year % 400 == 0))
            ? 29
            : 28;
      default:
        return 0;
    }
  }

  // Calculate the week number for the current date
  int _getCurrentWeekNumber() {
    final now = DateTime.now();
    final beginningOfYear = DateTime(now.year, 1, 1);
    final daysSinceStart = now.difference(beginningOfYear).inDays;
    return (daysSinceStart / 7).ceil();
  }

  // Get dates for a specific week in a month, limited to 7 days
  List<WeakName> getWeekData(String month, int year, int weekNumber) {
    int daysInMonth = getDaysInMonth(month, year);
    int startDay = (weekNumber - 1) * 7 + 1;

    // Ensure startDay doesn't exceed days in the month
    if (startDay > daysInMonth)
      return []; // Return an empty list if start day is out of month range

    // Set end day to either the end of the week or the last day of the month
    int endDay = startDay + 6;
    endDay = endDay > daysInMonth ? daysInMonth : endDay;

    // Generate WeakName objects for each day in the week
    return List.generate(
      endDay - startDay + 1,
      (index) {
        DateTime date =
            DateTime(year, months.indexOf(month) + 1, startDay + index);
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

  // Event handler for loading weekly data
  FutureOr<void> _onLoadWeekData(LoadWeekData event, Emitter<HomeState> emit) {
    try {
      print("${event.month}, ${event.year}, ${event.weekNumber}");
      final weekData = getWeekData(event.month, event.year, event.weekNumber);
      if (weekData.isEmpty) {
        emit(const HomeError("No data available for the selected week."));
      } else {
        emit(HomeLoaded(weakNames: weekData));
      }
    } catch (error) {
      emit(HomeError("Failed to load weekly data: $error"));
    }
  }
}
