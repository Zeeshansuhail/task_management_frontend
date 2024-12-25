import 'dart:math';

import 'package:flutter/material.dart';
import 'package:task_management_frontend/bloc/create_meeting/create_meeting_bloc.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';
import 'package:task_management_frontend/model/data_model/user/user_model.dart';

import '../core/strings.dart';

class CreateMeetingViewModel {
  String? nameError;
  String? startDateError;
  String? endDateError;
  String? priorityError;

  final meetingNameController = TextEditingController();
  final meetingDescriptionController = TextEditingController();
  final startDateController = TextEditingController();
  final endDateController = TextEditingController();
  final meetingStartTimeController = TextEditingController();
  final meetingEndTimeController = TextEditingController();
  final meetingRelatedStuffController = TextEditingController();
  final meetingUrlController = TextEditingController();

  bool isAlterTask = false;

  List<String> getRandomImages(int count, int membersLength) {
    final random = Random();
    final Set<String> selectedImages = {};

    // Select 'count' random images without duplicates
    while (selectedImages.length < count &&
        selectedImages.length < membersLength) {
      selectedImages.add(ImagesPath.memberAvatarPaths[
          random.nextInt(ImagesPath.memberAvatarPaths.length) + 0]);
    }

    return selectedImages.toList();
  }

  int getRemainingImagesCount(int displayLimit, int membersLength) {
    return membersLength > displayLimit ? membersLength - displayLimit : 0;
  }

  bool hasAddtional(int displayLimit, int membersLength) {
    final int remainingCount =
        getRemainingImagesCount(displayLimit, membersLength);
    final bool hasAdditional = remainingCount > 0;
    return hasAdditional;
  }

  // // Validation Methods
  // bool validate() {
  //   bool isValid = true;

  //   // Validate Task Name
  //   nameError =
  //       validateText(currentTask.task_name.toString(), fieldName: 'Task name');
  //   if (nameError != null) isValid = false;

  //   // Validate Start Date and End Date
  //   startDateError =
  //       validateDate(currentTask.task_start_date, fieldName: 'Start date');
  //   endDateError =
  //       validateDate(currentTask.task_end_date, fieldName: 'End date');
  //   if (startDateError != null || endDateError != null) isValid = false;

  //   // Validate Priority
  //   priorityError = validatePriority(currentTask.task_priority);
  //   if (priorityError != null) isValid = false;

  //   return isValid;
  // }

  String? validateText(String value, {String fieldName = 'This field'}) {
    if (value.isEmpty) {
      return '$fieldName cannot be empty';
    }
    return null;
  }

  String? validateDate(String? date, {String fieldName = 'Date'}) {
    if (date == null) {
      return '$fieldName is required';
    }
    return null;
  }

  String? validatePriority(String? priority) {
    if (priority == null || priority.isEmpty) {
      return 'Please select a priority';
    }
    return null;
  }

  void dispose() {
    meetingNameController.dispose();
    meetingDescriptionController.dispose();
  }

  void toggleAlertTask(
      CreateMeetingBloc createMeetingBloc, bool isAlertMeeting) {
    createMeetingBloc.add(ToggleAlertMeeting(isAlertMeeting));
  }

  void addInvitingMembers(CreateMeetingBloc createMeetingBloc, User user) {
    // Check if the user is already in the list (if not, add)
    final currentState = createMeetingBloc.state;
    final selectedMembers = currentState.userData ?? [];

    if (selectedMembers.any((element) => element.id == user.id)) {
      // If the user is already selected, dispatch RemoveMemberEvent
      createMeetingBloc.add(InvitingMember(user));
    } else {
      // If the user is not selected, dispatch AddMemberEvent
      createMeetingBloc.add(InvitingMember(user));
    }
  }

  bool validateInput() {
    return validateText(meetingNameController.text) == null &&
        validateDate(startDateController.text) == null &&
        validateDate(endDateController.text) == null &&
        validateDate(meetingStartTimeController.text) == null &&
        validateDate(meetingEndTimeController.text) == null &&
        validateText(meetingUrlController.text) == null;
  }

  void submitCreateMeeting(CreateMeetingBloc createMeetingBloc, int userID) {
    if (validateInput()) {
      final meeting = MeetingData(
          meeting_id: 1,
          meeting_user_id: userID,
          meeting_title: meetingNameController.text.trim(),
          meeting_start_date: DateTime.parse(startDateController.text.trim()),
          meeting_end_date: DateTime.parse(startDateController.text.trim()),
          meeting_start_time: meetingStartTimeController.text.trim(),
          meeting_end_time: meetingEndTimeController.text.trim(),
          meeting_description: meetingDescriptionController.text.trim(),
          meeting_status: 'Scheduled',
          meeting_inviting_member: createMeetingBloc.state.userData,
          meeting_related: meetingRelatedStuffController.text.trim(),
          meeting_link: meetingUrlController.text.trim());
      createMeetingBloc.add(CreateMeetingSubmitted(meeting));
    }
  }
}
