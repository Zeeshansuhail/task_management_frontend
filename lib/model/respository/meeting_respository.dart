import '../service/api_service/meeting_service.dart';
import 'package:task_management_frontend/model/data_model/meeting/meeting_model.dart';

class MeetingRespository {
  final MeetingService _meetingService;

  MeetingRespository(this._meetingService);

  // Fetch all meetings
  Future<MeetingResponse> fetchMeeting(String token) async {
    final response = await _meetingService.getMeeting(token);
    return MeetingResponse.fromJson(response);
  }

  // Fetch current meetings
  Future<MeetingResponse> fetchCurrentMeeting(String token) async {
    final response = await _meetingService.getCurrentMeeting(token);
    return MeetingResponse.fromJson(response);
  }

  // Fetch started meetings
  Future<MeetingResponse> fetchStartedMeeting(String token) async {
    final response = await _meetingService.getStartedMeeting(token);
    return MeetingResponse.fromJson(response);
  }

  // Fetch upcoming meetings
  Future<MeetingResponse> fetchUpcomingMeeting(String token) async {
    final response = await _meetingService.getUpcomingMeeting(token);
    return MeetingResponse.fromJson(response);
  }

  // Create a new meeting, returns true if successful
  Future<bool> createMeeting(
      String token, Map<String, dynamic> meetingData) async {
    final success = await _meetingService.createMeeting(token, meetingData);
    if (success['status_code'] == 201) {
      return true;
    }
    return false;
  }

  // Delete a new meeting, returns true if successful
  Future<bool> deleteMeeting(String token, int meetingId) async {
    final success = await _meetingService.deleteMeeting(token, meetingId);
    if (success['status_code'] == 204) {
      return true;
    }
    return false;
  }

  // Update meeting inviting members, returns true if successful
  Future<bool> updateMeetingInvitingMembers(
      String token, int taskId, List<int> invitingMembers) async {
    final success = await _meetingService.updateMeetingInvitingMembers(
        token, taskId, invitingMembers.join(','));
    if (success['status_code'] == 200) {
      return true;
    }
    return false;
  }

  // Update meeting status, returns true if successful
  Future<bool> updateMeetingStatus(
      String token, int taskId, String status) async {
    final success =
        await _meetingService.updateMeetingStatus(token, taskId, status);
    if (success['status_code'] == 200) {
      return true;
    }
    return false;
  }
}
