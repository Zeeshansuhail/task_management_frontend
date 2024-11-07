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
  int? get statusCode => throw _privateConstructorUsedError;
  String? get detail => throw _privateConstructorUsedError;
  List<MeetingData>? get meetingData => throw _privateConstructorUsedError;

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
  $Res call({int? statusCode, String? detail, List<MeetingData>? meetingData});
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
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? meetingData = freezed,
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
      meetingData: freezed == meetingData
          ? _value.meetingData
          : meetingData // ignore: cast_nullable_to_non_nullable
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
  $Res call({int? statusCode, String? detail, List<MeetingData>? meetingData});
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
    Object? statusCode = freezed,
    Object? detail = freezed,
    Object? meetingData = freezed,
  }) {
    return _then(_$MeetingResponseImpl(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as int?,
      detail: freezed == detail
          ? _value.detail
          : detail // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingData: freezed == meetingData
          ? _value._meetingData
          : meetingData // ignore: cast_nullable_to_non_nullable
              as List<MeetingData>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingResponseImpl implements _MeetingResponse {
  const _$MeetingResponseImpl(
      {this.statusCode, this.detail, final List<MeetingData>? meetingData})
      : _meetingData = meetingData;

  factory _$MeetingResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingResponseImplFromJson(json);

  @override
  final int? statusCode;
  @override
  final String? detail;
  final List<MeetingData>? _meetingData;
  @override
  List<MeetingData>? get meetingData {
    final value = _meetingData;
    if (value == null) return null;
    if (_meetingData is EqualUnmodifiableListView) return _meetingData;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'MeetingResponse(statusCode: $statusCode, detail: $detail, meetingData: $meetingData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingResponseImpl &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.detail, detail) || other.detail == detail) &&
            const DeepCollectionEquality()
                .equals(other._meetingData, _meetingData));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, statusCode, detail,
      const DeepCollectionEquality().hash(_meetingData));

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
      {final int? statusCode,
      final String? detail,
      final List<MeetingData>? meetingData}) = _$MeetingResponseImpl;

  factory _MeetingResponse.fromJson(Map<String, dynamic> json) =
      _$MeetingResponseImpl.fromJson;

  @override
  int? get statusCode;
  @override
  String? get detail;
  @override
  List<MeetingData>? get meetingData;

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
  int? get meetingId => throw _privateConstructorUsedError;
  int? get meetingUserId => throw _privateConstructorUsedError;
  String? get meetingTitle => throw _privateConstructorUsedError;
  String? get meetingDescription => throw _privateConstructorUsedError;
  DateTime? get meetingStartDate => throw _privateConstructorUsedError;
  String? get meetingStartTime => throw _privateConstructorUsedError;
  DateTime? get meetingEndDate => throw _privateConstructorUsedError;
  String? get meetingEndTime => throw _privateConstructorUsedError;
  String? get meetingStatus => throw _privateConstructorUsedError;
  String? get meetingInvitingMember => throw _privateConstructorUsedError;
  String? get meetingRelated => throw _privateConstructorUsedError;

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
      {int? meetingId,
      int? meetingUserId,
      String? meetingTitle,
      String? meetingDescription,
      DateTime? meetingStartDate,
      String? meetingStartTime,
      DateTime? meetingEndDate,
      String? meetingEndTime,
      String? meetingStatus,
      String? meetingInvitingMember,
      String? meetingRelated});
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
    Object? meetingId = freezed,
    Object? meetingUserId = freezed,
    Object? meetingTitle = freezed,
    Object? meetingDescription = freezed,
    Object? meetingStartDate = freezed,
    Object? meetingStartTime = freezed,
    Object? meetingEndDate = freezed,
    Object? meetingEndTime = freezed,
    Object? meetingStatus = freezed,
    Object? meetingInvitingMember = freezed,
    Object? meetingRelated = freezed,
  }) {
    return _then(_value.copyWith(
      meetingId: freezed == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as int?,
      meetingUserId: freezed == meetingUserId
          ? _value.meetingUserId
          : meetingUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      meetingTitle: freezed == meetingTitle
          ? _value.meetingTitle
          : meetingTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingDescription: freezed == meetingDescription
          ? _value.meetingDescription
          : meetingDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingStartDate: freezed == meetingStartDate
          ? _value.meetingStartDate
          : meetingStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meetingStartTime: freezed == meetingStartTime
          ? _value.meetingStartTime
          : meetingStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingEndDate: freezed == meetingEndDate
          ? _value.meetingEndDate
          : meetingEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meetingEndTime: freezed == meetingEndTime
          ? _value.meetingEndTime
          : meetingEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingStatus: freezed == meetingStatus
          ? _value.meetingStatus
          : meetingStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingInvitingMember: freezed == meetingInvitingMember
          ? _value.meetingInvitingMember
          : meetingInvitingMember // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingRelated: freezed == meetingRelated
          ? _value.meetingRelated
          : meetingRelated // ignore: cast_nullable_to_non_nullable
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
      {int? meetingId,
      int? meetingUserId,
      String? meetingTitle,
      String? meetingDescription,
      DateTime? meetingStartDate,
      String? meetingStartTime,
      DateTime? meetingEndDate,
      String? meetingEndTime,
      String? meetingStatus,
      String? meetingInvitingMember,
      String? meetingRelated});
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
    Object? meetingId = freezed,
    Object? meetingUserId = freezed,
    Object? meetingTitle = freezed,
    Object? meetingDescription = freezed,
    Object? meetingStartDate = freezed,
    Object? meetingStartTime = freezed,
    Object? meetingEndDate = freezed,
    Object? meetingEndTime = freezed,
    Object? meetingStatus = freezed,
    Object? meetingInvitingMember = freezed,
    Object? meetingRelated = freezed,
  }) {
    return _then(_$MeetingDataImpl(
      meetingId: freezed == meetingId
          ? _value.meetingId
          : meetingId // ignore: cast_nullable_to_non_nullable
              as int?,
      meetingUserId: freezed == meetingUserId
          ? _value.meetingUserId
          : meetingUserId // ignore: cast_nullable_to_non_nullable
              as int?,
      meetingTitle: freezed == meetingTitle
          ? _value.meetingTitle
          : meetingTitle // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingDescription: freezed == meetingDescription
          ? _value.meetingDescription
          : meetingDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingStartDate: freezed == meetingStartDate
          ? _value.meetingStartDate
          : meetingStartDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meetingStartTime: freezed == meetingStartTime
          ? _value.meetingStartTime
          : meetingStartTime // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingEndDate: freezed == meetingEndDate
          ? _value.meetingEndDate
          : meetingEndDate // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      meetingEndTime: freezed == meetingEndTime
          ? _value.meetingEndTime
          : meetingEndTime // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingStatus: freezed == meetingStatus
          ? _value.meetingStatus
          : meetingStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingInvitingMember: freezed == meetingInvitingMember
          ? _value.meetingInvitingMember
          : meetingInvitingMember // ignore: cast_nullable_to_non_nullable
              as String?,
      meetingRelated: freezed == meetingRelated
          ? _value.meetingRelated
          : meetingRelated // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeetingDataImpl implements _MeetingData {
  const _$MeetingDataImpl(
      {this.meetingId,
      this.meetingUserId,
      this.meetingTitle,
      this.meetingDescription,
      this.meetingStartDate,
      this.meetingStartTime,
      this.meetingEndDate,
      this.meetingEndTime,
      this.meetingStatus,
      this.meetingInvitingMember,
      this.meetingRelated});

  factory _$MeetingDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeetingDataImplFromJson(json);

  @override
  final int? meetingId;
  @override
  final int? meetingUserId;
  @override
  final String? meetingTitle;
  @override
  final String? meetingDescription;
  @override
  final DateTime? meetingStartDate;
  @override
  final String? meetingStartTime;
  @override
  final DateTime? meetingEndDate;
  @override
  final String? meetingEndTime;
  @override
  final String? meetingStatus;
  @override
  final String? meetingInvitingMember;
  @override
  final String? meetingRelated;

  @override
  String toString() {
    return 'MeetingData(meetingId: $meetingId, meetingUserId: $meetingUserId, meetingTitle: $meetingTitle, meetingDescription: $meetingDescription, meetingStartDate: $meetingStartDate, meetingStartTime: $meetingStartTime, meetingEndDate: $meetingEndDate, meetingEndTime: $meetingEndTime, meetingStatus: $meetingStatus, meetingInvitingMember: $meetingInvitingMember, meetingRelated: $meetingRelated)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeetingDataImpl &&
            (identical(other.meetingId, meetingId) ||
                other.meetingId == meetingId) &&
            (identical(other.meetingUserId, meetingUserId) ||
                other.meetingUserId == meetingUserId) &&
            (identical(other.meetingTitle, meetingTitle) ||
                other.meetingTitle == meetingTitle) &&
            (identical(other.meetingDescription, meetingDescription) ||
                other.meetingDescription == meetingDescription) &&
            (identical(other.meetingStartDate, meetingStartDate) ||
                other.meetingStartDate == meetingStartDate) &&
            (identical(other.meetingStartTime, meetingStartTime) ||
                other.meetingStartTime == meetingStartTime) &&
            (identical(other.meetingEndDate, meetingEndDate) ||
                other.meetingEndDate == meetingEndDate) &&
            (identical(other.meetingEndTime, meetingEndTime) ||
                other.meetingEndTime == meetingEndTime) &&
            (identical(other.meetingStatus, meetingStatus) ||
                other.meetingStatus == meetingStatus) &&
            (identical(other.meetingInvitingMember, meetingInvitingMember) ||
                other.meetingInvitingMember == meetingInvitingMember) &&
            (identical(other.meetingRelated, meetingRelated) ||
                other.meetingRelated == meetingRelated));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      meetingId,
      meetingUserId,
      meetingTitle,
      meetingDescription,
      meetingStartDate,
      meetingStartTime,
      meetingEndDate,
      meetingEndTime,
      meetingStatus,
      meetingInvitingMember,
      meetingRelated);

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
      {final int? meetingId,
      final int? meetingUserId,
      final String? meetingTitle,
      final String? meetingDescription,
      final DateTime? meetingStartDate,
      final String? meetingStartTime,
      final DateTime? meetingEndDate,
      final String? meetingEndTime,
      final String? meetingStatus,
      final String? meetingInvitingMember,
      final String? meetingRelated}) = _$MeetingDataImpl;

  factory _MeetingData.fromJson(Map<String, dynamic> json) =
      _$MeetingDataImpl.fromJson;

  @override
  int? get meetingId;
  @override
  int? get meetingUserId;
  @override
  String? get meetingTitle;
  @override
  String? get meetingDescription;
  @override
  DateTime? get meetingStartDate;
  @override
  String? get meetingStartTime;
  @override
  DateTime? get meetingEndDate;
  @override
  String? get meetingEndTime;
  @override
  String? get meetingStatus;
  @override
  String? get meetingInvitingMember;
  @override
  String? get meetingRelated;

  /// Create a copy of MeetingData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MeetingDataImplCopyWith<_$MeetingDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
