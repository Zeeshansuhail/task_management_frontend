import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:task_management_frontend/model/respository/meeting_respository.dart';
import '../../model/data_model/meeting/meeting_model.dart';
import '../../model/data_model/user/user_model.dart';
import '../../model/service/local_db_service/shared_pref_service.dart';

part 'create_meeting_event.dart';
part 'create_meeting_state.dart';

class CreateMeetingBloc extends Bloc<CreateMeetingEvent, CreateMeetingState> {
  final MeetingRespository meetingRespository;
  final SharedPrefService sharedPrefService;

  CreateMeetingBloc(this.meetingRespository, this.sharedPrefService)
      : super(CreateMeetingInitial()) {
    on<CreateMeetingSubmitted>(_onMeetingSubmitted);
    on<ToggleAlertMeeting>(_onToggleAlertMeeting);
    on<InvitingMember>(_addOrRemoveInvitingMembers); // Updated here
  }

  void _onMeetingSubmitted(
      CreateMeetingSubmitted event, Emitter<CreateMeetingState> emit) async {
    emit(CreateMeetingLoading(userData: state.userData));

    try {
      final taskInput = {
        'meeting_user_id': event.meetingData.meeting_user_id ?? 0,
        'meeting_title': event.meetingData.meeting_title.toString(),
        'meeting_start_date': DateFormat('yyyy-MM-dd')
            .format(event.meetingData.meeting_start_date ?? DateTime.now()),
        'meeting_start_time': event.meetingData.meeting_start_time,
        'meeting_end_date': DateFormat('yyyy-MM-dd')
            .format(event.meetingData.meeting_end_date ?? DateTime.now()),
        'meeting_end_time': event.meetingData.meeting_end_time,
        'meeting_description': event.meetingData.meeting_description,
        'meeting_status': event.meetingData.meeting_status,
        'meeting_inviting_member':
            (event.meetingData.meeting_inviting_member?.isNotEmpty ?? false)
                ? event.meetingData.meeting_inviting_member
                    ?.map((element) => element.id.toString())
                    .toString()
                    .replaceAll('(', '')
                    .replaceAll(')', '')
                : event.meetingData.meeting_user_id.toString(),
        'meeting_link': event.meetingData.meeting_link,
        'meeting_related': event.meetingData.meeting_related
      };

      // Simulate API call or task creation logic
      final token = await sharedPrefService.getAccessToken();
      final success =
          await meetingRespository.createMeeting(token.toString(), taskInput);
      if (success) {
        emit(CreateMeetingSuccess(event.meetingData, userData: state.userData));
      } else {
        emit(CreateMeetingFailure(
            error: "Failed to create task", userData: state.userData));
      }
    } catch (e) {
      emit(CreateMeetingFailure(
          error: "Failed to create task $e", userData: state.userData));
    }
  }

  void _onToggleAlertMeeting(
      ToggleAlertMeeting event, Emitter<CreateMeetingState> emit) {
    emit(MeetingAlertToggled(
        isAlertMeeting: !state.isAlertMeeting, userData: state.userData));
  }

  // Updated this method to handle both adding and removing members
  void _addOrRemoveInvitingMembers(
      InvitingMember event, Emitter<CreateMeetingState> emit) {
    if (state is InvitingMembersState) {
      final currentState = state as InvitingMembersState;

      final updatedUsers = List<User>.from(currentState.invitedUsers);

      // Check if the user is already invited
      if (updatedUsers.contains(event.user)) {
        // Remove user if already in the list
        updatedUsers.remove(event.user);
      } else {
        // Add user if not already invited
        updatedUsers.add(event.user);
      }

      // Emit the updated state with invited users
      emit(currentState.copyWith(invitedUsers: updatedUsers));
    } else {
      // If the state isn't InvitingMembersState, we create it
      emit(InvitingMembersState(
        isAlertMeeting: state.isAlertMeeting,
        userData: state.userData,
        invitedUsers: [event.user], // Adding the user as the first member
      ));
    }
  }
}
