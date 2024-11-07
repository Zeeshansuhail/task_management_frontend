// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TaskResponse _$TaskResponseFromJson(Map<String, dynamic> json) {
  return _TaskResponse.fromJson(json);
}

/// @nodoc
mixin _$TaskResponse {
  int? get statusCode => throw _privateConstructorUsedError;
  String? get detail => throw _privateConstructorUsedError;
  List<TaskData>? get taskData => throw _privateConstructorUsedError;

  /// Serializes this TaskResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskResponseCopyWith<TaskResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskResponseCopyWith<$Res> {
  factory $TaskResponseCopyWith(
          TaskResponse value, $Res Function(TaskResponse) then) =
      _$TaskResponseCopyWithImpl<$Res, TaskResponse>;
  @useResult
  $Res call({int? statusCode, String? detail, List<TaskData>? taskData});
}

/// @nodoc
class _$TaskResponseCopyWithImpl<$Res, $Val extends TaskResponse>
    implements $TaskResponseCopyWith<$Res> {
  _$TaskResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? taskData = freezed,
  }) {
    return _then(_value.copyWith(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      taskData: freezed == taskData
          ? _value.taskData
          : taskData // ignore: cast_nullable_to_non_nullable
              as List<TaskData>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaskResponseImplCopyWith<$Res>
    implements $TaskResponseCopyWith<$Res> {
  factory _$$TaskResponseImplCopyWith(
          _$TaskResponseImpl value, $Res Function(_$TaskResponseImpl) then) =
      __$$TaskResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? statusCode, String? detail, List<TaskData>? taskData});
}

/// @nodoc
class __$$TaskResponseImplCopyWithImpl<$Res>
    extends _$TaskResponseCopyWithImpl<$Res, _$TaskResponseImpl>
    implements _$$TaskResponseImplCopyWith<$Res> {
  __$$TaskResponseImplCopyWithImpl(
      _$TaskResponseImpl _value, $Res Function(_$TaskResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? taskData = freezed,
  }) {
    return _then(_$TaskResponseImpl(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      taskData: freezed == taskData
          ? _value._taskData
          : taskData // ignore: cast_nullable_to_non_nullable
              as List<TaskData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskResponseImpl implements _TaskResponse {
  const _$TaskResponseImpl(
      {this.statusCode, this.detail, final List<TaskData>? taskData})
      : _taskData = taskData;

  factory _$TaskResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskResponseImplFromJson(json);

  @override
  final int? statusCode;
  @override
  final String? detail;
  final List<TaskData>? _taskData;
  @override
  List<TaskData>? get taskData {
    final value = _taskData;
    if (value == null) return null;
    if (_taskData is EqualUnmodifiableListView) return _taskData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TaskResponse(statusCode: $statusCode, detail: $detail, taskData: $taskData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskResponseImpl &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality().equals(other._taskData, _taskData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, statusCode, detail,
      const DeepCollectionEquality().hash(_taskData));

  /// Create a copy of TaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskResponseImplCopyWith<_$TaskResponseImpl> get copyWith =>
      __$$TaskResponseImplCopyWithImpl<_$TaskResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskResponseImplToJson(
      this,
    );
  }
}

abstract class _TaskResponse implements TaskResponse {
  const factory _TaskResponse(
      {final int? statusCode,
      final String? detail,
      final List<TaskData>? taskData}) = _$TaskResponseImpl;

  factory _TaskResponse.fromJson(Map<String, dynamic> json) =
      _$TaskResponseImpl.fromJson;

  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  List<TaskData>? get taskData;

  /// Create a copy of TaskResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskResponseImplCopyWith<_$TaskResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

TaskData _$TaskDataFromJson(Map<String, dynamic> json) {
  return _TaskData.fromJson(json);
}

/// @nodoc
mixin _$TaskData {
  int? get taskId => throw _privateConstructorUsedError;
  int? get userId => throw _privateConstructorUsedError;
  String? get taskName => throw _privateConstructorUsedError;
  DateTime? get taskStartDate => throw _privateConstructorUsedError;
  DateTime? get taskEndDate => throw _privateConstructorUsedError;
  String? get taskDescription => throw _privateConstructorUsedError;
  String? get taskRelated => throw _privateConstructorUsedError;
  String? get taskPriority => throw _privateConstructorUsedError;
  String? get taskWorkingMembers => throw _privateConstructorUsedError;
  String? get taskStatus => throw _privateConstructorUsedError;
  int? get taskProgress => throw _privateConstructorUsedError;
  List<SubTask>? get subtasks => throw _privateConstructorUsedError;

  /// Serializes this TaskData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TaskData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TaskDataCopyWith<TaskData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskDataCopyWith<$Res> {
  factory $TaskDataCopyWith(TaskData value, $Res Function(TaskData) then) =
      _$TaskDataCopyWithImpl<$Res, TaskData>;
  @useResult
  $Res call(
      {int? taskId,
      int? userId,
      String? taskName,
      DateTime? taskStartDate,
      DateTime? taskEndDate,
      String? taskDescription,
      String? taskRelated,
      String? taskPriority,
      String? taskWorkingMembers,
      String? taskStatus,
      int? taskProgress,
      List<SubTask>? subtasks});
}

/// @nodoc
class _$TaskDataCopyWithImpl<$Res, $Val extends TaskData>
    implements $TaskDataCopyWith<$Res> {
  _$TaskDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TaskData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = freezed,
    Object? userId = freezed,
    Object? taskName = freezed,
    Object? taskStartDate = freezed,
    Object? taskEndDate = freezed,
    Object? taskDescription = freezed,
    Object? taskRelated = freezed,
    Object? taskPriority = freezed,
    Object? taskWorkingMembers = freezed,
    Object? taskStatus = freezed,
    Object? taskProgress = freezed,
    Object? subtasks = freezed,
  }) {
    return _then(_value.copyWith(
      taskId: freezed == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      taskName: freezed == taskName
          ? _value.taskName
          : taskName // ignore: cast_nullable_to_non_nullable
              as String?,
      taskStartDate: freezed == taskStartDate
          ? _value.taskStartDate
          : taskStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      taskEndDate: freezed == taskEndDate
          ? _value.taskEndDate
          : taskEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      taskDescription: freezed == taskDescription
          ? _value.taskDescription
          : taskDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      taskRelated: freezed == taskRelated
          ? _value.taskRelated
          : taskRelated // ignore: cast_nullable_to_non_nullable
              as String?,
      taskPriority: freezed == taskPriority
          ? _value.taskPriority
          : taskPriority // ignore: cast_nullable_to_non_nullable
              as String?,
      taskWorkingMembers: freezed == taskWorkingMembers
          ? _value.taskWorkingMembers
          : taskWorkingMembers // ignore: cast_nullable_to_non_nullable
              as String?,
      taskStatus: freezed == taskStatus
          ? _value.taskStatus
          : taskStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      taskProgress: freezed == taskProgress
          ? _value.taskProgress
          : taskProgress // ignore: cast_nullable_to_non_nullable
              as int?,
      subtasks: freezed == subtasks
          ? _value.subtasks
          : subtasks // ignore: cast_nullable_to_non_nullable
              as List<SubTask>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TaskDataImplCopyWith<$Res>
    implements $TaskDataCopyWith<$Res> {
  factory _$$TaskDataImplCopyWith(
          _$TaskDataImpl value, $Res Function(_$TaskDataImpl) then) =
      __$$TaskDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? taskId,
      int? userId,
      String? taskName,
      DateTime? taskStartDate,
      DateTime? taskEndDate,
      String? taskDescription,
      String? taskRelated,
      String? taskPriority,
      String? taskWorkingMembers,
      String? taskStatus,
      int? taskProgress,
      List<SubTask>? subtasks});
}

/// @nodoc
class __$$TaskDataImplCopyWithImpl<$Res>
    extends _$TaskDataCopyWithImpl<$Res, _$TaskDataImpl>
    implements _$$TaskDataImplCopyWith<$Res> {
  __$$TaskDataImplCopyWithImpl(
      _$TaskDataImpl _value, $Res Function(_$TaskDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of TaskData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? taskId = freezed,
    Object? userId = freezed,
    Object? taskName = freezed,
    Object? taskStartDate = freezed,
    Object? taskEndDate = freezed,
    Object? taskDescription = freezed,
    Object? taskRelated = freezed,
    Object? taskPriority = freezed,
    Object? taskWorkingMembers = freezed,
    Object? taskStatus = freezed,
    Object? taskProgress = freezed,
    Object? subtasks = freezed,
  }) {
    return _then(_$TaskDataImpl(
      taskId: freezed == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int?,
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      taskName: freezed == taskName
          ? _value.taskName
          : taskName // ignore: cast_nullable_to_non_nullable
              as String?,
      taskStartDate: freezed == taskStartDate
          ? _value.taskStartDate
          : taskStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      taskEndDate: freezed == taskEndDate
          ? _value.taskEndDate
          : taskEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      taskDescription: freezed == taskDescription
          ? _value.taskDescription
          : taskDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      taskRelated: freezed == taskRelated
          ? _value.taskRelated
          : taskRelated // ignore: cast_nullable_to_non_nullable
              as String?,
      taskPriority: freezed == taskPriority
          ? _value.taskPriority
          : taskPriority // ignore: cast_nullable_to_non_nullable
              as String?,
      taskWorkingMembers: freezed == taskWorkingMembers
          ? _value.taskWorkingMembers
          : taskWorkingMembers // ignore: cast_nullable_to_non_nullable
              as String?,
      taskStatus: freezed == taskStatus
          ? _value.taskStatus
          : taskStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      taskProgress: freezed == taskProgress
          ? _value.taskProgress
          : taskProgress // ignore: cast_nullable_to_non_nullable
              as int?,
      subtasks: freezed == subtasks
          ? _value._subtasks
          : subtasks // ignore: cast_nullable_to_non_nullable
              as List<SubTask>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskDataImpl implements _TaskData {
  const _$TaskDataImpl(
      {this.taskId,
      this.userId,
      this.taskName,
      this.taskStartDate,
      this.taskEndDate,
      this.taskDescription,
      this.taskRelated,
      this.taskPriority,
      this.taskWorkingMembers,
      this.taskStatus,
      this.taskProgress,
      final List<SubTask>? subtasks})
      : _subtasks = subtasks;

  factory _$TaskDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskDataImplFromJson(json);

  @override
  final int? taskId;
  @override
  final int? userId;
  @override
  final String? taskName;
  @override
  final DateTime? taskStartDate;
  @override
  final DateTime? taskEndDate;
  @override
  final String? taskDescription;
  @override
  final String? taskRelated;
  @override
  final String? taskPriority;
  @override
  final String? taskWorkingMembers;
  @override
  final String? taskStatus;
  @override
  final int? taskProgress;
  final List<SubTask>? _subtasks;
  @override
  List<SubTask>? get subtasks {
    final value = _subtasks;
    if (value == null) return null;
    if (_subtasks is EqualUnmodifiableListView) return _subtasks;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TaskData(taskId: $taskId, userId: $userId, taskName: $taskName, taskStartDate: $taskStartDate, taskEndDate: $taskEndDate, taskDescription: $taskDescription, taskRelated: $taskRelated, taskPriority: $taskPriority, taskWorkingMembers: $taskWorkingMembers, taskStatus: $taskStatus, taskProgress: $taskProgress, subtasks: $subtasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskDataImpl &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.taskName, taskName) ||
                other.taskName == taskName) &&
            (identical(other.taskStartDate, taskStartDate) ||
                other.taskStartDate == taskStartDate) &&
            (identical(other.taskEndDate, taskEndDate) ||
                other.taskEndDate == taskEndDate) &&
            (identical(other.taskDescription, taskDescription) ||
                other.taskDescription == taskDescription) &&
            (identical(other.taskRelated, taskRelated) ||
                other.taskRelated == taskRelated) &&
            (identical(other.taskPriority, taskPriority) ||
                other.taskPriority == taskPriority) &&
            (identical(other.taskWorkingMembers, taskWorkingMembers) ||
                other.taskWorkingMembers == taskWorkingMembers) &&
            (identical(other.taskStatus, taskStatus) ||
                other.taskStatus == taskStatus) &&
            (identical(other.taskProgress, taskProgress) ||
                other.taskProgress == taskProgress) &&
            const DeepCollectionEquality().equals(other._subtasks, _subtasks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      taskId,
      userId,
      taskName,
      taskStartDate,
      taskEndDate,
      taskDescription,
      taskRelated,
      taskPriority,
      taskWorkingMembers,
      taskStatus,
      taskProgress,
      const DeepCollectionEquality().hash(_subtasks));

  /// Create a copy of TaskData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TaskDataImplCopyWith<_$TaskDataImpl> get copyWith =>
      __$$TaskDataImplCopyWithImpl<_$TaskDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TaskDataImplToJson(
      this,
    );
  }
}

abstract class _TaskData implements TaskData {
  const factory _TaskData(
      {final int? taskId,
      final int? userId,
      final String? taskName,
      final DateTime? taskStartDate,
      final DateTime? taskEndDate,
      final String? taskDescription,
      final String? taskRelated,
      final String? taskPriority,
      final String? taskWorkingMembers,
      final String? taskStatus,
      final int? taskProgress,
      final List<SubTask>? subtasks}) = _$TaskDataImpl;

  factory _TaskData.fromJson(Map<String, dynamic> json) =
      _$TaskDataImpl.fromJson;

  @override
  int? get taskId;
  @override
  int? get userId;
  @override
  String? get taskName;
  @override
  DateTime? get taskStartDate;
  @override
  DateTime? get taskEndDate;
  @override
  String? get taskDescription;
  @override
  String? get taskRelated;
  @override
  String? get taskPriority;
  @override
  String? get taskWorkingMembers;
  @override
  String? get taskStatus;
  @override
  int? get taskProgress;
  @override
  List<SubTask>? get subtasks;

  /// Create a copy of TaskData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TaskDataImplCopyWith<_$TaskDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

SubTask _$SubTaskFromJson(Map<String, dynamic> json) {
  return _SubTask.fromJson(json);
}

/// @nodoc
mixin _$SubTask {
  int? get subId => throw _privateConstructorUsedError;
  int? get taskId => throw _privateConstructorUsedError;
  String? get subTaskName => throw _privateConstructorUsedError;
  bool? get isCheckedCompleted => throw _privateConstructorUsedError;

  /// Serializes this SubTask to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SubTaskCopyWith<SubTask> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SubTaskCopyWith<$Res> {
  factory $SubTaskCopyWith(SubTask value, $Res Function(SubTask) then) =
      _$SubTaskCopyWithImpl<$Res, SubTask>;
  @useResult
  $Res call(
      {int? subId, int? taskId, String? subTaskName, bool? isCheckedCompleted});
}

/// @nodoc
class _$SubTaskCopyWithImpl<$Res, $Val extends SubTask>
    implements $SubTaskCopyWith<$Res> {
  _$SubTaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subId = freezed,
    Object? taskId = freezed,
    Object? subTaskName = freezed,
    Object? isCheckedCompleted = freezed,
  }) {
    return _then(_value.copyWith(
      subId: freezed == subId
          ? _value.subId
          : subId // ignore: cast_nullable_to_non_nullable
              as int?,
      taskId: freezed == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int?,
      subTaskName: freezed == subTaskName
          ? _value.subTaskName
          : subTaskName // ignore: cast_nullable_to_non_nullable
              as String?,
      isCheckedCompleted: freezed == isCheckedCompleted
          ? _value.isCheckedCompleted
          : isCheckedCompleted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SubTaskImplCopyWith<$Res> implements $SubTaskCopyWith<$Res> {
  factory _$$SubTaskImplCopyWith(
          _$SubTaskImpl value, $Res Function(_$SubTaskImpl) then) =
      __$$SubTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? subId, int? taskId, String? subTaskName, bool? isCheckedCompleted});
}

/// @nodoc
class __$$SubTaskImplCopyWithImpl<$Res>
    extends _$SubTaskCopyWithImpl<$Res, _$SubTaskImpl>
    implements _$$SubTaskImplCopyWith<$Res> {
  __$$SubTaskImplCopyWithImpl(
      _$SubTaskImpl _value, $Res Function(_$SubTaskImpl) _then)
      : super(_value, _then);

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? subId = freezed,
    Object? taskId = freezed,
    Object? subTaskName = freezed,
    Object? isCheckedCompleted = freezed,
  }) {
    return _then(_$SubTaskImpl(
      subId: freezed == subId
          ? _value.subId
          : subId // ignore: cast_nullable_to_non_nullable
              as int?,
      taskId: freezed == taskId
          ? _value.taskId
          : taskId // ignore: cast_nullable_to_non_nullable
              as int?,
      subTaskName: freezed == subTaskName
          ? _value.subTaskName
          : subTaskName // ignore: cast_nullable_to_non_nullable
              as String?,
      isCheckedCompleted: freezed == isCheckedCompleted
          ? _value.isCheckedCompleted
          : isCheckedCompleted // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTaskImpl implements _SubTask {
  const _$SubTaskImpl(
      {this.subId, this.taskId, this.subTaskName, this.isCheckedCompleted});

  factory _$SubTaskImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTaskImplFromJson(json);

  @override
  final int? subId;
  @override
  final int? taskId;
  @override
  final String? subTaskName;
  @override
  final bool? isCheckedCompleted;

  @override
  String toString() {
    return 'SubTask(subId: $subId, taskId: $taskId, subTaskName: $subTaskName, isCheckedCompleted: $isCheckedCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTaskImpl &&
            (identical(other.subId, subId) || other.subId == subId) &&
            (identical(other.taskId, taskId) || other.taskId == taskId) &&
            (identical(other.subTaskName, subTaskName) ||
                other.subTaskName == subTaskName) &&
            (identical(other.isCheckedCompleted, isCheckedCompleted) ||
                other.isCheckedCompleted == isCheckedCompleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, subId, taskId, subTaskName, isCheckedCompleted);

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubTaskImplCopyWith<_$SubTaskImpl> get copyWith =>
      __$$SubTaskImplCopyWithImpl<_$SubTaskImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SubTaskImplToJson(
      this,
    );
  }
}

abstract class _SubTask implements SubTask {
  const factory _SubTask(
      {final int? subId,
      final int? taskId,
      final String? subTaskName,
      final bool? isCheckedCompleted}) = _$SubTaskImpl;

  factory _SubTask.fromJson(Map<String, dynamic> json) = _$SubTaskImpl.fromJson;

  @override
  int? get subId;
  @override
  int? get taskId;
  @override
  String? get subTaskName;
  @override
  bool? get isCheckedCompleted;

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubTaskImplCopyWith<_$SubTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
