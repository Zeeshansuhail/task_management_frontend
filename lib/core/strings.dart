const String appName = "Task Management";
const String name = "name";
const String userName = "login";

class ImagesPath {
  static const String userAvatar = "assets/images/avatar.png";
  static const String userAvatar1 = "assets/images/avatar1.png";
  static const String userAvatar2 = "assets/images/avatar2.png";
  static const String userAvatar3 = "assets/images/avatar3.png";
  static const String computer = "assets/images/computer.png";
  static const String noMeetings = "assets/images/meeting.gif";

  static const List<String> memberAvatarPaths = [
    userAvatar,
    userAvatar1,
    userAvatar2,
    userAvatar3
  ];
}

class ApiResponseMessage {
  static const String unknownError = "Something went wrong, Try again later.";
  static const String authenticated = "Logged in Successfully...";
}

class AppText {}
