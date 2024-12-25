// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'meeting_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MeetingResponse _$MeetingResponseFromJson(Map<String, dynamic> json) {
  return _MeetingResponse.fromJson(json);
}

/// @nodoc
mixin _$MeetingResponse {
  int? get status_code => throw _privateConstructorUsedError;
  String? get detail => throw _privateConstructorUsedError;
  List<MeetingData>? get meeting_data => throw _privateConstructorUsedError;

  /// Serializes this MeetingResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeetingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingResponseCopyWith<MeetingResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingResponseCopyWith<$Res> {
  factory $MeetingResponseCopyWith(
          MeetingResponse value, $Res Function(MeetingResponse) then) =
      _$MeetingResponseCopyWithImpl<$Res, MeetingResponse>;
  @useResult
  $Res call(
      {int? status_code, String? detail, List<MeetingData>? meeting_data});
}

/// @nodoc
class _$MeetingResponseCopyWithImpl<$Res, $Val extends MeetingResponse>
    implements $MeetingResponseCopyWith<$Res> {
  _$MeetingResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status_code = freezed,
    Object? detail = freezed,
    Object? meeting_data = freezed,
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
      meeting_data: freezed == meeting_data
          ? _value.meeting_data
          : meeting_data // ignore: cast_nullable_to_non_nullable
              as List<MeetingData>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeetingResponseImplCopyWith<$Res>
    implements $MeetingResponseCopyWith<$Res> {
  factory _$$MeetingResponseImplCopyWith(_$MeetingResponseImpl value,
          $Res Function(_$MeetingResponseImpl) then) =
      __$$MeetingResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status_code, String? detail, List<MeetingData>? meeting_data});
}

/// @nodoc
class __$$MeetingResponseImplCopyWithImpl<$Res>
    extends _$MeetingResponseCopyWithImpl<$Res, _$MeetingResponseImpl>
    implements _$$MeetingResponseImplCopyWith<$Res> {
  __$$MeetingResponseImplCopyWithImpl(
      _$MeetingResponseImpl _value, $Res Function(_$MeetingResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeetingResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status_code = freezed,
    Object? detail = freezed,
    Object? meeting_data = freezed,
  }) {
    return _then(_$MeetingResponseImpl(
      status_code: freezed == status_code
          ? _value.status_code
          : status_code // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_data: freezed == meeting_data
          ? _value._meeting_data
          : meeting_data // ignore: cast_nullable_to_non_nullable
              as List<MeetingData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingResponseImpl implements _MeetingResponse {
  const _$MeetingResponseImpl(
      {this.status_code, this.detail, final List<MeetingData>? meeting_data})
      : _meeting_data = meeting_data;

  factory _$MeetingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingResponseImplFromJson(json);

  @override
  final int? status_code;
  @override
  final String? detail;
  final List<MeetingData>? _meeting_data;
  @override
  List<MeetingData>? get meeting_data {
    final value = _meeting_data;
    if (value == null) return null;
    if (_meeting_data is EqualUnmodifiableListView) return _meeting_data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MeetingResponse(status_code: $status_code, detail: $detail, meeting_data: $meeting_data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingResponseImpl &&
            (identical(other.status_code, status_code) ||
                other.status_code == status_code) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality()
                .equals(other._meeting_data, _meeting_data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, status_code, detail,
      const DeepCollectionEquality().hash(_meeting_data));

  /// Create a copy of MeetingResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingResponseImplCopyWith<_$MeetingResponseImpl> get copyWith =>
      __$$MeetingResponseImplCopyWithImpl<_$MeetingResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeetingResponseImplToJson(
      this,
    );
  }
}

abstract class _MeetingResponse implements MeetingResponse {
  const factory _MeetingResponse(
      {final int? status_code,
      final String? detail,
      final List<MeetingData>? meeting_data}) = _$MeetingResponseImpl;

  factory _MeetingResponse.fromJson(Map<String, dynamic> json) =
      _$MeetingResponseImpl.fromJson;

  @override
  int? get status_code;
  @override
  String? get detail;
  @override
  List<MeetingData>? get meeting_data;

  /// Create a copy of MeetingResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingResponseImplCopyWith<_$MeetingResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

MeetingData _$MeetingDataFromJson(Map<String, dynamic> json) {
  return _MeetingData.fromJson(json);
}

/// @nodoc
mixin _$MeetingData {
  int? get meeting_id => throw _privateConstructorUsedError;
  int? get meeting_user_id => throw _privateConstructorUsedError;
  String? get meeting_title => throw _privateConstructorUsedError;
  String? get meeting_description => throw _privateConstructorUsedError;
  DateTime? get meeting_start_date => throw _privateConstructorUsedError;
  String? get meeting_start_time => throw _privateConstructorUsedError;
  DateTime? get meeting_end_date => throw _privateConstructorUsedError;
  String? get meeting_end_time => throw _privateConstructorUsedError;
  String? get meeting_status => throw _privateConstructorUsedError;
  List<User>? get meeting_inviting_member => throw _privateConstructorUsedError;
  String? get meeting_related => throw _privateConstructorUsedError;
  String? get meeting_link => throw _privateConstructorUsedError;

  /// Serializes this MeetingData to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MeetingDataCopyWith<MeetingData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeetingDataCopyWith<$Res> {
  factory $MeetingDataCopyWith(
          MeetingData value, $Res Function(MeetingData) then) =
      _$MeetingDataCopyWithImpl<$Res, MeetingData>;
  @useResult
  $Res call(
      {int? meeting_id,
      int? meeting_user_id,
      String? meeting_title,
      String? meeting_description,
      DateTime? meeting_start_date,
      String? meeting_start_time,
      DateTime? meeting_end_date,
      String? meeting_end_time,
      String? meeting_status,
      List<User>? meeting_inviting_member,
      String? meeting_related,
      String? meeting_link});
}

/// @nodoc
class _$MeetingDataCopyWithImpl<$Res, $Val extends MeetingData>
    implements $MeetingDataCopyWith<$Res> {
  _$MeetingDataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meeting_id = freezed,
    Object? meeting_user_id = freezed,
    Object? meeting_title = freezed,
    Object? meeting_description = freezed,
    Object? meeting_start_date = freezed,
    Object? meeting_start_time = freezed,
    Object? meeting_end_date = freezed,
    Object? meeting_end_time = freezed,
    Object? meeting_status = freezed,
    Object? meeting_inviting_member = freezed,
    Object? meeting_related = freezed,
    Object? meeting_link = freezed,
  }) {
    return _then(_value.copyWith(
      meeting_id: freezed == meeting_id
          ? _value.meeting_id
          : meeting_id // ignore: cast_nullable_to_non_nullable
              as int?,
      meeting_user_id: freezed == meeting_user_id
          ? _value.meeting_user_id
          : meeting_user_id // ignore: cast_nullable_to_non_nullable
              as int?,
      meeting_title: freezed == meeting_title
          ? _value.meeting_title
          : meeting_title // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_description: freezed == meeting_description
          ? _value.meeting_description
          : meeting_description // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_start_date: freezed == meeting_start_date
          ? _value.meeting_start_date
          : meeting_start_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meeting_start_time: freezed == meeting_start_time
          ? _value.meeting_start_time
          : meeting_start_time // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_end_date: freezed == meeting_end_date
          ? _value.meeting_end_date
          : meeting_end_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meeting_end_time: freezed == meeting_end_time
          ? _value.meeting_end_time
          : meeting_end_time // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_status: freezed == meeting_status
          ? _value.meeting_status
          : meeting_status // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_inviting_member: freezed == meeting_inviting_member
          ? _value.meeting_inviting_member
          : meeting_inviting_member // ignore: cast_nullable_to_non_nullable
              as List<User>?,
      meeting_related: freezed == meeting_related
          ? _value.meeting_related
          : meeting_related // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_link: freezed == meeting_link
          ? _value.meeting_link
          : meeting_link // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeetingDataImplCopyWith<$Res>
    implements $MeetingDataCopyWith<$Res> {
  factory _$$MeetingDataImplCopyWith(
          _$MeetingDataImpl value, $Res Function(_$MeetingDataImpl) then) =
      __$$MeetingDataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? meeting_id,
      int? meeting_user_id,
      String? meeting_title,
      String? meeting_description,
      DateTime? meeting_start_date,
      String? meeting_start_time,
      DateTime? meeting_end_date,
      String? meeting_end_time,
      String? meeting_status,
      List<User>? meeting_inviting_member,
      String? meeting_related,
      String? meeting_link});
}

/// @nodoc
class __$$MeetingDataImplCopyWithImpl<$Res>
    extends _$MeetingDataCopyWithImpl<$Res, _$MeetingDataImpl>
    implements _$$MeetingDataImplCopyWith<$Res> {
  __$$MeetingDataImplCopyWithImpl(
      _$MeetingDataImpl _value, $Res Function(_$MeetingDataImpl) _then)
      : super(_value, _then);

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? meeting_id = freezed,
    Object? meeting_user_id = freezed,
    Object? meeting_title = freezed,
    Object? meeting_description = freezed,
    Object? meeting_start_date = freezed,
    Object? meeting_start_time = freezed,
    Object? meeting_end_date = freezed,
    Object? meeting_end_time = freezed,
    Object? meeting_status = freezed,
    Object? meeting_inviting_member = freezed,
    Object? meeting_related = freezed,
    Object? meeting_link = freezed,
  }) {
    return _then(_$MeetingDataImpl(
      meeting_id: freezed == meeting_id
          ? _value.meeting_id
          : meeting_id // ignore: cast_nullable_to_non_nullable
              as int?,
      meeting_user_id: freezed == meeting_user_id
          ? _value.meeting_user_id
          : meeting_user_id // ignore: cast_nullable_to_non_nullable
              as int?,
      meeting_title: freezed == meeting_title
          ? _value.meeting_title
          : meeting_title // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_description: freezed == meeting_description
          ? _value.meeting_description
          : meeting_description // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_start_date: freezed == meeting_start_date
          ? _value.meeting_start_date
          : meeting_start_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meeting_start_time: freezed == meeting_start_time
          ? _value.meeting_start_time
          : meeting_start_time // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_end_date: freezed == meeting_end_date
          ? _value.meeting_end_date
          : meeting_end_date // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meeting_end_time: freezed == meeting_end_time
          ? _value.meeting_end_time
          : meeting_end_time // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_status: freezed == meeting_status
          ? _value.meeting_status
          : meeting_status // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_inviting_member: freezed == meeting_inviting_member
          ? _value._meeting_inviting_member
          : meeting_inviting_member // ignore: cast_nullable_to_non_nullable
              as List<User>?,
      meeting_related: freezed == meeting_related
          ? _value.meeting_related
          : meeting_related // ignore: cast_nullable_to_non_nullable
              as String?,
      meeting_link: freezed == meeting_link
          ? _value.meeting_link
          : meeting_link // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingDataImpl implements _MeetingData {
  const _$MeetingDataImpl(
      {this.meeting_id,
      this.meeting_user_id,
      this.meeting_title,
      this.meeting_description,
      this.meeting_start_date,
      this.meeting_start_time,
      this.meeting_end_date,
      this.meeting_end_time,
      this.meeting_status,
      final List<User>? meeting_inviting_member,
      this.meeting_related,
      this.meeting_link})
      : _meeting_inviting_member = meeting_inviting_member;

  factory _$MeetingDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingDataImplFromJson(json);

  @override
  final int? meeting_id;
  @override
  final int? meeting_user_id;
  @override
  final String? meeting_title;
  @override
  final String? meeting_description;
  @override
  final DateTime? meeting_start_date;
  @override
  final String? meeting_start_time;
  @override
  final DateTime? meeting_end_date;
  @override
  final String? meeting_end_time;
  @override
  final String? meeting_status;
  final List<User>? _meeting_inviting_member;
  @override
  List<User>? get meeting_inviting_member {
    final value = _meeting_inviting_member;
    if (value == null) return null;
    if (_meeting_inviting_member is EqualUnmodifiableListView)
      return _meeting_inviting_member;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? meeting_related;
  @override
  final String? meeting_link;

  @override
  String toString() {
    return 'MeetingData(meeting_id: $meeting_id, meeting_user_id: $meeting_user_id, meeting_title: $meeting_title, meeting_description: $meeting_description, meeting_start_date: $meeting_start_date, meeting_start_time: $meeting_start_time, meeting_end_date: $meeting_end_date, meeting_end_time: $meeting_end_time, meeting_status: $meeting_status, meeting_inviting_member: $meeting_inviting_member, meeting_related: $meeting_related, meeting_link: $meeting_link)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingDataImpl &&
            (identical(other.meeting_id, meeting_id) ||
                other.meeting_id == meeting_id) &&
            (identical(other.meeting_user_id, meeting_user_id) ||
                other.meeting_user_id == meeting_user_id) &&
            (identical(other.meeting_title, meeting_title) ||
                other.meeting_title == meeting_title) &&
            (identical(other.meeting_description, meeting_description) ||
                other.meeting_description == meeting_description) &&
            (identical(other.meeting_start_date, meeting_start_date) ||
                other.meeting_start_date == meeting_start_date) &&
            (identical(other.meeting_start_time, meeting_start_time) ||
                other.meeting_start_time == meeting_start_time) &&
            (identical(other.meeting_end_date, meeting_end_date) ||
                other.meeting_end_date == meeting_end_date) &&
            (identical(other.meeting_end_time, meeting_end_time) ||
                other.meeting_end_time == meeting_end_time) &&
            (identical(other.meeting_status, meeting_status) ||
                other.meeting_status == meeting_status) &&
            const DeepCollectionEquality().equals(
                other._meeting_inviting_member, _meeting_inviting_member) &&
            (identical(other.meeting_related, meeting_related) ||
                other.meeting_related == meeting_related) &&
            (identical(other.meeting_link, meeting_link) ||
                other.meeting_link == meeting_link));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      meeting_id,
      meeting_user_id,
      meeting_title,
      meeting_description,
      meeting_start_date,
      meeting_start_time,
      meeting_end_date,
      meeting_end_time,
      meeting_status,
      const DeepCollectionEquality().hash(_meeting_inviting_member),
      meeting_related,
      meeting_link);

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MeetingDataImplCopyWith<_$MeetingDataImpl> get copyWith =>
      __$$MeetingDataImplCopyWithImpl<_$MeetingDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeetingDataImplToJson(
      this,
    );
  }
}

abstract class _MeetingData implements MeetingData {
  const factory _MeetingData(
      {final int? meeting_id,
      final int? meeting_user_id,
      final String? meeting_title,
      final String? meeting_description,
      final DateTime? meeting_start_date,
      final String? meeting_start_time,
      final DateTime? meeting_end_date,
      final String? meeting_end_time,
      final String? meeting_status,
      final List<User>? meeting_inviting_member,
      final String? meeting_related,
      final String? meeting_link}) = _$MeetingDataImpl;

  factory _MeetingData.fromJson(Map<String, dynamic> json) =
      _$MeetingDataImpl.fromJson;

  @override
  int? get meeting_id;
  @override
  int? get meeting_user_id;
  @override
  String? get meeting_title;
  @override
  String? get meeting_description;
  @override
  DateTime? get meeting_start_date;
  @override
  String? get meeting_start_time;
  @override
  DateTime? get meeting_end_date;
  @override
  String? get meeting_end_time;
  @override
  String? get meeting_status;
  @override
  List<User>? get meeting_inviting_member;
  @override
  String? get meeting_related;
  @override
  String? get meeting_link;

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingDataImplCopyWith<_$MeetingDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
