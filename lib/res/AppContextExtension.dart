import 'package:flutter/cupertino.dart';
import 'package:task_management_frontend/res/Resources.dart';

extension AppContextExtension on BuildContext {
  Resources get resources => Resources.of(this);
}