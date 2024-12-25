import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';

import '../../model/data_model/meeting/meeting_model.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';

part 'view_all_meetings_event.dart';
part 'view_all_meetings_state.dart';

class ViewAllMeetingsBloc
    extends Bloc<ViewAllMeetingsEvent, ViewAllMeetingsState> {
  final MeetingRespository meetingRespository;
  final SharedPrefService sharedPrefService;

  ViewAllMeetingsBloc(this.meetingRespository, this.sharedPrefService)
      : super(const AllMeetingsInitial()) {
    on<LoadStartedMeetings>(_onFilterStartedMeeting);
    on<LoadUpcomingMeetings>(_onFilterUpcomingMeeting);
    // on<SwitchFilterEvent>(_onSwitchFilter);

    add(LoadStartedMeetings(meetingStatus: state.meetingStatus));
  }

  FutureOr<void> _onFilterStartedMeeting(
      LoadStartedMeetings event, Emitter<ViewAllMeetingsState> emit) async {
    emit(AllMeetingsLoading(meetingStatus: event.meetingStatus));
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await meetingRespository.fetchStartedMeeting(token.toString());
      final allMeetingData = response.meeting_data ?? [];
      emit(AllMeetingsLoaded(
          meeting: allMeetingData, meetingStatus: event.meetingStatus));
    } catch (error) {
      emit(AllMeetingsError(
          message: "Failed to load meetings: $error",
          meetingStatus: state.meetingStatus));
    }
  }

  FutureOr<void> _onFilterUpcomingMeeting(
      LoadUpcomingMeetings event, Emitter<ViewAllMeetingsState> emit) async {
    emit(AllMeetingsLoading(meetingStatus: event.meetingStatus));
    try {
      final token = await sharedPrefService.getAccessToken();
      final response =
          await meetingRespository.fetchUpcomingMeeting(token.toString());
      final allMeetingData = response.meeting_data ?? [];
      emit(AllMeetingsLoaded(
          meeting: allMeetingData, meetingStatus: event.meetingStatus));
    } catch (error) {
      emit(AllMeetingsError(
          message: "Failed to load meetings: $error",
          meetingStatus: state.meetingStatus));
    }
  }
}
