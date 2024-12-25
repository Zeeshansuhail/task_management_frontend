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
  int? get status_code => throw _privateConstructorUsedError;
  String? get detail => throw _privateConstructorUsedError;
  List<TaskData>? get task_data => throw _privateConstructorUsedError;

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
  $Res call({int? status_code, String? detail, List<TaskData>? task_data});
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
    Object? status_code = freezed,
    Object? detail = freezed,
    Object? task_data = freezed,
  }) {
    return _then(_value.copyWith(
      status_code: freezed == status_code
          ? _value.status_code
          : status_code // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      task_data: freezed == task_data
          ? _value.task_data
          : task_data // ignore: cast_nullable_to_non_nullable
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
  $Res call({int? status_code, String? detail, List<TaskData>? task_data});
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
    Object? status_code = freezed,
    Object? detail = freezed,
    Object? task_data = freezed,
  }) {
    return _then(_$TaskResponseImpl(
      status_code: freezed == status_code
          ? _value.status_code
          : status_code // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      task_data: freezed == task_data
          ? _value._task_data
          : task_data // ignore: cast_nullable_to_non_nullable
              as List<TaskData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TaskResponseImpl implements _TaskResponse {
  const _$TaskResponseImpl(
      {this.status_code, this.detail, final List<TaskData>? task_data})
      : _task_data = task_data;

  factory _$TaskResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskResponseImplFromJson(json);

  @override
  final int? status_code;
  @override
  final String? detail;
  final List<TaskData>? _task_data;
  @override
  List<TaskData>? get task_data {
    final value = _task_data;
    if (value == null) return null;
    if (_task_data is EqualUnmodifiableListView) return _task_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TaskResponse(status_code: $status_code, detail: $detail, task_data: $task_data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskResponseImpl &&
            (identical(other.status_code, status_code) ||
                other.status_code == status_code) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality()
                .equals(other._task_data, _task_data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status_code, detail,
      const DeepCollectionEquality().hash(_task_data));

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
      {final int? status_code,
      final String? detail,
      final List<TaskData>? task_data}) = _$TaskResponseImpl;

  factory _TaskResponse.fromJson(Map<String, dynamic> json) =
      _$TaskResponseImpl.fromJson;

  @override
  int? get status_code;
  @override
  String? get detail;
  @override
  List<TaskData>? get task_data;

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
  int? get task_id => throw _privateConstructorUsedError;
  int? get user_id => throw _privateConstructorUsedError;
  String? get task_name => throw _privateConstructorUsedError;
  DateTime? get task_start_date => throw _privateConstructorUsedError;
  DateTime? get task_end_date => throw _privateConstructorUsedError;
  String? get task_description => throw _privateConstructorUsedError;
  String? get task_related => throw _privateConstructorUsedError;
  String? get task_priority => throw _privateConstructorUsedError;
  List<User>? get task_working_members => throw _privateConstructorUsedError;
  String? get task_status => throw _privateConstructorUsedError;
  int? get task_progress => throw _privateConstructorUsedError;
  bool get alertEnabled => throw _privateConstructorUsedError;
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
      {int? task_id,
      int? user_id,
      String? task_name,
      DateTime? task_start_date,
      DateTime? task_end_date,
      String? task_description,
      String? task_related,
      String? task_priority,
      List<User>? task_working_members,
      String? task_status,
      int? task_progress,
      bool alertEnabled,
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
    Object? task_id = freezed,
    Object? user_id = freezed,
    Object? task_name = freezed,
    Object? task_start_date = freezed,
    Object? task_end_date = freezed,
    Object? task_description = freezed,
    Object? task_related = freezed,
    Object? task_priority = freezed,
    Object? task_working_members = freezed,
    Object? task_status = freezed,
    Object? task_progress = freezed,
    Object? alertEnabled = null,
    Object? subtasks = freezed,
  }) {
    return _then(_value.copyWith(
      task_id: freezed == task_id
          ? _value.task_id
          : task_id // ignore: cast_nullable_to_non_nullable
              as int?,
      user_id: freezed == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as int?,
      task_name: freezed == task_name
          ? _value.task_name
          : task_name // ignore: cast_nullable_to_non_nullable
              as String?,
      task_start_date: freezed == task_start_date
          ? _value.task_start_date
          : task_start_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      task_end_date: freezed == task_end_date
          ? _value.task_end_date
          : task_end_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      task_description: freezed == task_description
          ? _value.task_description
          : task_description // ignore: cast_nullable_to_non_nullable
              as String?,
      task_related: freezed == task_related
          ? _value.task_related
          : task_related // ignore: cast_nullable_to_non_nullable
              as String?,
      task_priority: freezed == task_priority
          ? _value.task_priority
          : task_priority // ignore: cast_nullable_to_non_nullable
              as String?,
      task_working_members: freezed == task_working_members
          ? _value.task_working_members
          : task_working_members // ignore: cast_nullable_to_non_nullable
              as List<User>?,
      task_status: freezed == task_status
          ? _value.task_status
          : task_status // ignore: cast_nullable_to_non_nullable
              as String?,
      task_progress: freezed == task_progress
          ? _value.task_progress
          : task_progress // ignore: cast_nullable_to_non_nullable
              as int?,
      alertEnabled: null == alertEnabled
          ? _value.alertEnabled
          : alertEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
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
      {int? task_id,
      int? user_id,
      String? task_name,
      DateTime? task_start_date,
      DateTime? task_end_date,
      String? task_description,
      String? task_related,
      String? task_priority,
      List<User>? task_working_members,
      String? task_status,
      int? task_progress,
      bool alertEnabled,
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
    Object? task_id = freezed,
    Object? user_id = freezed,
    Object? task_name = freezed,
    Object? task_start_date = freezed,
    Object? task_end_date = freezed,
    Object? task_description = freezed,
    Object? task_related = freezed,
    Object? task_priority = freezed,
    Object? task_working_members = freezed,
    Object? task_status = freezed,
    Object? task_progress = freezed,
    Object? alertEnabled = null,
    Object? subtasks = freezed,
  }) {
    return _then(_$TaskDataImpl(
      task_id: freezed == task_id
          ? _value.task_id
          : task_id // ignore: cast_nullable_to_non_nullable
              as int?,
      user_id: freezed == user_id
          ? _value.user_id
          : user_id // ignore: cast_nullable_to_non_nullable
              as int?,
      task_name: freezed == task_name
          ? _value.task_name
          : task_name // ignore: cast_nullable_to_non_nullable
              as String?,
      task_start_date: freezed == task_start_date
          ? _value.task_start_date
          : task_start_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      task_end_date: freezed == task_end_date
          ? _value.task_end_date
          : task_end_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      task_description: freezed == task_description
          ? _value.task_description
          : task_description // ignore: cast_nullable_to_non_nullable
              as String?,
      task_related: freezed == task_related
          ? _value.task_related
          : task_related // ignore: cast_nullable_to_non_nullable
              as String?,
      task_priority: freezed == task_priority
          ? _value.task_priority
          : task_priority // ignore: cast_nullable_to_non_nullable
              as String?,
      task_working_members: freezed == task_working_members
          ? _value._task_working_members
          : task_working_members // ignore: cast_nullable_to_non_nullable
              as List<User>?,
      task_status: freezed == task_status
          ? _value.task_status
          : task_status // ignore: cast_nullable_to_non_nullable
              as String?,
      task_progress: freezed == task_progress
          ? _value.task_progress
          : task_progress // ignore: cast_nullable_to_non_nullable
              as int?,
      alertEnabled: null == alertEnabled
          ? _value.alertEnabled
          : alertEnabled // ignore: cast_nullable_to_non_nullable
              as bool,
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
      {this.task_id,
      this.user_id,
      this.task_name,
      this.task_start_date,
      this.task_end_date,
      this.task_description,
      this.task_related,
      this.task_priority,
      final List<User>? task_working_members,
      this.task_status,
      this.task_progress,
      this.alertEnabled = false,
      final List<SubTask>? subtasks})
      : _task_working_members = task_working_members,
        _subtasks = subtasks;

  factory _$TaskDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$TaskDataImplFromJson(json);

  @override
  final int? task_id;
  @override
  final int? user_id;
  @override
  final String? task_name;
  @override
  final DateTime? task_start_date;
  @override
  final DateTime? task_end_date;
  @override
  final String? task_description;
  @override
  final String? task_related;
  @override
  final String? task_priority;
  final List<User>? _task_working_members;
  @override
  List<User>? get task_working_members {
    final value = _task_working_members;
    if (value == null) return null;
    if (_task_working_members is EqualUnmodifiableListView)
      return _task_working_members;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? task_status;
  @override
  final int? task_progress;
  @override
  @JsonKey()
  final bool alertEnabled;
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
    return 'TaskData(task_id: $task_id, user_id: $user_id, task_name: $task_name, task_start_date: $task_start_date, task_end_date: $task_end_date, task_description: $task_description, task_related: $task_related, task_priority: $task_priority, task_working_members: $task_working_members, task_status: $task_status, task_progress: $task_progress, alertEnabled: $alertEnabled, subtasks: $subtasks)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TaskDataImpl &&
            (identical(other.task_id, task_id) || other.task_id == task_id) &&
            (identical(other.user_id, user_id) || other.user_id == user_id) &&
            (identical(other.task_name, task_name) ||
                other.task_name == task_name) &&
            (identical(other.task_start_date, task_start_date) ||
                other.task_start_date == task_start_date) &&
            (identical(other.task_end_date, task_end_date) ||
                other.task_end_date == task_end_date) &&
            (identical(other.task_description, task_description) ||
                other.task_description == task_description) &&
            (identical(other.task_related, task_related) ||
                other.task_related == task_related) &&
            (identical(other.task_priority, task_priority) ||
                other.task_priority == task_priority) &&
            const DeepCollectionEquality()
                .equals(other._task_working_members, _task_working_members) &&
            (identical(other.task_status, task_status) ||
                other.task_status == task_status) &&
            (identical(other.task_progress, task_progress) ||
                other.task_progress == task_progress) &&
            (identical(other.alertEnabled, alertEnabled) ||
                other.alertEnabled == alertEnabled) &&
            const DeepCollectionEquality().equals(other._subtasks, _subtasks));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      task_id,
      user_id,
      task_name,
      task_start_date,
      task_end_date,
      task_description,
      task_related,
      task_priority,
      const DeepCollectionEquality().hash(_task_working_members),
      task_status,
      task_progress,
      alertEnabled,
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
      {final int? task_id,
      final int? user_id,
      final String? task_name,
      final DateTime? task_start_date,
      final DateTime? task_end_date,
      final String? task_description,
      final String? task_related,
      final String? task_priority,
      final List<User>? task_working_members,
      final String? task_status,
      final int? task_progress,
      final bool alertEnabled,
      final List<SubTask>? subtasks}) = _$TaskDataImpl;

  factory _TaskData.fromJson(Map<String, dynamic> json) =
      _$TaskDataImpl.fromJson;

  @override
  int? get task_id;
  @override
  int? get user_id;
  @override
  String? get task_name;
  @override
  DateTime? get task_start_date;
  @override
  DateTime? get task_end_date;
  @override
  String? get task_description;
  @override
  String? get task_related;
  @override
  String? get task_priority;
  @override
  List<User>? get task_working_members;
  @override
  String? get task_status;
  @override
  int? get task_progress;
  @override
  bool get alertEnabled;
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
  int? get sub_id => throw _privateConstructorUsedError;
  int? get task_id => throw _privateConstructorUsedError;
  String? get sub_task_name => throw _privateConstructorUsedError;
  bool? get is_checked_completed => throw _privateConstructorUsedError;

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
      {int? sub_id,
      int? task_id,
      String? sub_task_name,
      bool? is_checked_completed});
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
    Object? sub_id = freezed,
    Object? task_id = freezed,
    Object? sub_task_name = freezed,
    Object? is_checked_completed = freezed,
  }) {
    return _then(_value.copyWith(
      sub_id: freezed == sub_id
          ? _value.sub_id
          : sub_id // ignore: cast_nullable_to_non_nullable
              as int?,
      task_id: freezed == task_id
          ? _value.task_id
          : task_id // ignore: cast_nullable_to_non_nullable
              as int?,
      sub_task_name: freezed == sub_task_name
          ? _value.sub_task_name
          : sub_task_name // ignore: cast_nullable_to_non_nullable
              as String?,
      is_checked_completed: freezed == is_checked_completed
          ? _value.is_checked_completed
          : is_checked_completed // ignore: cast_nullable_to_non_nullable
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
      {int? sub_id,
      int? task_id,
      String? sub_task_name,
      bool? is_checked_completed});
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
    Object? sub_id = freezed,
    Object? task_id = freezed,
    Object? sub_task_name = freezed,
    Object? is_checked_completed = freezed,
  }) {
    return _then(_$SubTaskImpl(
      sub_id: freezed == sub_id
          ? _value.sub_id
          : sub_id // ignore: cast_nullable_to_non_nullable
              as int?,
      task_id: freezed == task_id
          ? _value.task_id
          : task_id // ignore: cast_nullable_to_non_nullable
              as int?,
      sub_task_name: freezed == sub_task_name
          ? _value.sub_task_name
          : sub_task_name // ignore: cast_nullable_to_non_nullable
              as String?,
      is_checked_completed: freezed == is_checked_completed
          ? _value.is_checked_completed
          : is_checked_completed // ignore: cast_nullable_to_non_nullable
              as bool?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SubTaskImpl implements _SubTask {
  const _$SubTaskImpl(
      {this.sub_id,
      this.task_id,
      this.sub_task_name,
      this.is_checked_completed});

  factory _$SubTaskImpl.fromJson(Map<String, dynamic> json) =>
      _$$SubTaskImplFromJson(json);

  @override
  final int? sub_id;
  @override
  final int? task_id;
  @override
  final String? sub_task_name;
  @override
  final bool? is_checked_completed;

  @override
  String toString() {
    return 'SubTask(sub_id: $sub_id, task_id: $task_id, sub_task_name: $sub_task_name, is_checked_completed: $is_checked_completed)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubTaskImpl &&
            (identical(other.sub_id, sub_id) || other.sub_id == sub_id) &&
            (identical(other.task_id, task_id) || other.task_id == task_id) &&
            (identical(other.sub_task_name, sub_task_name) ||
                other.sub_task_name == sub_task_name) &&
            (identical(other.is_checked_completed, is_checked_completed) ||
                other.is_checked_completed == is_checked_completed));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, sub_id, task_id, sub_task_name, is_checked_completed);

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
      {final int? sub_id,
      final int? task_id,
      final String? sub_task_name,
      final bool? is_checked_completed}) = _$SubTaskImpl;

  factory _SubTask.fromJson(Map<String, dynamic> json) = _$SubTaskImpl.fromJson;

  @override
  int? get sub_id;
  @override
  int? get task_id;
  @override
  String? get sub_task_name;
  @override
  bool? get is_checked_completed;

  /// Create a copy of SubTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubTaskImplCopyWith<_$SubTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
