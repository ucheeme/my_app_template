// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginResponse _$LoginResponseFromJson(Map<String, dynamic> json) {
  return _LoginResponse.fromJson(json);
}

/// @nodoc
mixin _$LoginResponse {
  @JsonKey(name: 'success')
  bool? get statusCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'message')
  String? get statusDescription => throw _privateConstructorUsedError;
  @JsonKey(name: 'data')
  Data? get data => throw _privateConstructorUsedError;

  /// Serializes this LoginResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LoginResponseCopyWith<LoginResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginResponseCopyWith<$Res> {
  factory $LoginResponseCopyWith(
          LoginResponse value, $Res Function(LoginResponse) then) =
      _$LoginResponseCopyWithImpl<$Res, LoginResponse>;
  @useResult
  $Res call(
      {@JsonKey(name: 'success') bool? statusCode,
      @JsonKey(name: 'message') String? statusDescription,
      @JsonKey(name: 'data') Data? data});

  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class _$LoginResponseCopyWithImpl<$Res, $Val extends LoginResponse>
    implements $LoginResponseCopyWith<$Res> {
  _$LoginResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = freezed,
    Object? statusDescription = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusDescription: freezed == statusDescription
          ? _value.statusDescription
          : statusDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Data?,
    ) as $Val);
  }

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $DataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$LoginResponseImplCopyWith<$Res>
    implements $LoginResponseCopyWith<$Res> {
  factory _$$LoginResponseImplCopyWith(
          _$LoginResponseImpl value, $Res Function(_$LoginResponseImpl) then) =
      __$$LoginResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'success') bool? statusCode,
      @JsonKey(name: 'message') String? statusDescription,
      @JsonKey(name: 'data') Data? data});

  @override
  $DataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$LoginResponseImplCopyWithImpl<$Res>
    extends _$LoginResponseCopyWithImpl<$Res, _$LoginResponseImpl>
    implements _$$LoginResponseImplCopyWith<$Res> {
  __$$LoginResponseImplCopyWithImpl(
      _$LoginResponseImpl _value, $Res Function(_$LoginResponseImpl) _then)
      : super(_value, _then);

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? statusCode = freezed,
    Object? statusDescription = freezed,
    Object? data = freezed,
  }) {
    return _then(_$LoginResponseImpl(
      statusCode: freezed == statusCode
          ? _value.statusCode
          : statusCode // ignore: cast_nullable_to_non_nullable
              as bool?,
      statusDescription: freezed == statusDescription
          ? _value.statusDescription
          : statusDescription // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as Data?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginResponseImpl implements _LoginResponse {
  const _$LoginResponseImpl(
      {@JsonKey(name: 'success') this.statusCode,
      @JsonKey(name: 'message') this.statusDescription,
      @JsonKey(name: 'data') this.data});

  factory _$LoginResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginResponseImplFromJson(json);

  @override
  @JsonKey(name: 'success')
  final bool? statusCode;
  @override
  @JsonKey(name: 'message')
  final String? statusDescription;
  @override
  @JsonKey(name: 'data')
  final Data? data;

  @override
  String toString() {
    return 'LoginResponse(statusCode: $statusCode, statusDescription: $statusDescription, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginResponseImpl &&
            (identical(other.statusCode, statusCode) ||
                other.statusCode == statusCode) &&
            (identical(other.statusDescription, statusDescription) ||
                other.statusDescription == statusDescription) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, statusCode, statusDescription, data);

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      __$$LoginResponseImplCopyWithImpl<_$LoginResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginResponseImplToJson(
      this,
    );
  }
}

abstract class _LoginResponse implements LoginResponse {
  const factory _LoginResponse(
      {@JsonKey(name: 'success') final bool? statusCode,
      @JsonKey(name: 'message') final String? statusDescription,
      @JsonKey(name: 'data') final Data? data}) = _$LoginResponseImpl;

  factory _LoginResponse.fromJson(Map<String, dynamic> json) =
      _$LoginResponseImpl.fromJson;

  @override
  @JsonKey(name: 'success')
  bool? get statusCode;
  @override
  @JsonKey(name: 'message')
  String? get statusDescription;
  @override
  @JsonKey(name: 'data')
  Data? get data;

  /// Create a copy of LoginResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LoginResponseImplCopyWith<_$LoginResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

Data _$DataFromJson(Map<String, dynamic> json) {
  return _Data.fromJson(json);
}

/// @nodoc
mixin _$Data {
  @JsonKey(name: 'user')
  User? get user => throw _privateConstructorUsedError;
  @JsonKey(name: 'registrationProgress')
  String? get registrationProgress => throw _privateConstructorUsedError;
  @JsonKey(name: 'authType')
  String? get authType => throw _privateConstructorUsedError;
  @JsonKey(name: 'token')
  String? get token => throw _privateConstructorUsedError;

  /// Serializes this Data to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DataCopyWith<Data> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DataCopyWith<$Res> {
  factory $DataCopyWith(Data value, $Res Function(Data) then) =
      _$DataCopyWithImpl<$Res, Data>;
  @useResult
  $Res call(
      {@JsonKey(name: 'user') User? user,
      @JsonKey(name: 'registrationProgress') String? registrationProgress,
      @JsonKey(name: 'authType') String? authType,
      @JsonKey(name: 'token') String? token});

  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class _$DataCopyWithImpl<$Res, $Val extends Data>
    implements $DataCopyWith<$Res> {
  _$DataCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? registrationProgress = freezed,
    Object? authType = freezed,
    Object? token = freezed,
  }) {
    return _then(_value.copyWith(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      registrationProgress: freezed == registrationProgress
          ? _value.registrationProgress
          : registrationProgress // ignore: cast_nullable_to_non_nullable
              as String?,
      authType: freezed == authType
          ? _value.authType
          : authType // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UserCopyWith<$Res>? get user {
    if (_value.user == null) {
      return null;
    }

    return $UserCopyWith<$Res>(_value.user!, (value) {
      return _then(_value.copyWith(user: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$DataImplCopyWith<$Res> implements $DataCopyWith<$Res> {
  factory _$$DataImplCopyWith(
          _$DataImpl value, $Res Function(_$DataImpl) then) =
      __$$DataImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'user') User? user,
      @JsonKey(name: 'registrationProgress') String? registrationProgress,
      @JsonKey(name: 'authType') String? authType,
      @JsonKey(name: 'token') String? token});

  @override
  $UserCopyWith<$Res>? get user;
}

/// @nodoc
class __$$DataImplCopyWithImpl<$Res>
    extends _$DataCopyWithImpl<$Res, _$DataImpl>
    implements _$$DataImplCopyWith<$Res> {
  __$$DataImplCopyWithImpl(_$DataImpl _value, $Res Function(_$DataImpl) _then)
      : super(_value, _then);

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? user = freezed,
    Object? registrationProgress = freezed,
    Object? authType = freezed,
    Object? token = freezed,
  }) {
    return _then(_$DataImpl(
      user: freezed == user
          ? _value.user
          : user // ignore: cast_nullable_to_non_nullable
              as User?,
      registrationProgress: freezed == registrationProgress
          ? _value.registrationProgress
          : registrationProgress // ignore: cast_nullable_to_non_nullable
              as String?,
      authType: freezed == authType
          ? _value.authType
          : authType // ignore: cast_nullable_to_non_nullable
              as String?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DataImpl implements _Data {
  const _$DataImpl(
      {@JsonKey(name: 'user') this.user,
      @JsonKey(name: 'registrationProgress') this.registrationProgress,
      @JsonKey(name: 'authType') this.authType,
      @JsonKey(name: 'token') this.token});

  factory _$DataImpl.fromJson(Map<String, dynamic> json) =>
      _$$DataImplFromJson(json);

  @override
  @JsonKey(name: 'user')
  final User? user;
  @override
  @JsonKey(name: 'registrationProgress')
  final String? registrationProgress;
  @override
  @JsonKey(name: 'authType')
  final String? authType;
  @override
  @JsonKey(name: 'token')
  final String? token;

  @override
  String toString() {
    return 'Data(user: $user, registrationProgress: $registrationProgress, authType: $authType, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DataImpl &&
            (identical(other.user, user) || other.user == user) &&
            (identical(other.registrationProgress, registrationProgress) ||
                other.registrationProgress == registrationProgress) &&
            (identical(other.authType, authType) ||
                other.authType == authType) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, user, registrationProgress, authType, token);

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      __$$DataImplCopyWithImpl<_$DataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DataImplToJson(
      this,
    );
  }
}

abstract class _Data implements Data {
  const factory _Data(
      {@JsonKey(name: 'user') final User? user,
      @JsonKey(name: 'registrationProgress') final String? registrationProgress,
      @JsonKey(name: 'authType') final String? authType,
      @JsonKey(name: 'token') final String? token}) = _$DataImpl;

  factory _Data.fromJson(Map<String, dynamic> json) = _$DataImpl.fromJson;

  @override
  @JsonKey(name: 'user')
  User? get user;
  @override
  @JsonKey(name: 'registrationProgress')
  String? get registrationProgress;
  @override
  @JsonKey(name: 'authType')
  String? get authType;
  @override
  @JsonKey(name: 'token')
  String? get token;

  /// Create a copy of Data
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DataImplCopyWith<_$DataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

User _$UserFromJson(Map<String, dynamic> json) {
  return _User.fromJson(json);
}

/// @nodoc
mixin _$User {
  @JsonKey(name: 'userId')
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'id')
  int? get id => throw _privateConstructorUsedError;
  @JsonKey(name: 'email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'profilePhoto')
  String? get profilePhoto => throw _privateConstructorUsedError;
  @JsonKey(name: 'firstName')
  String? get firstName => throw _privateConstructorUsedError;
  @JsonKey(name: 'lastName')
  String? get lastName => throw _privateConstructorUsedError;
  @JsonKey(name: 'phoneNumber')
  String? get phoneNumber => throw _privateConstructorUsedError;
  @JsonKey(name: 'gender')
  String? get gender => throw _privateConstructorUsedError;
  @JsonKey(name: 'faculty')
  String? get faculty => throw _privateConstructorUsedError;
  @JsonKey(name: 'university')
  String? get university => throw _privateConstructorUsedError;
  @JsonKey(name: 'department')
  String? get department => throw _privateConstructorUsedError;
  @JsonKey(name: 'faculty_id')
  int? get facultyId => throw _privateConstructorUsedError;
  @JsonKey(name: 'university_id')
  int? get universityId => throw _privateConstructorUsedError;
  @JsonKey(name: 'department_id')
  int? get departmentId => throw _privateConstructorUsedError;
  @JsonKey(name: 'authType')
  String? get authType => throw _privateConstructorUsedError;
  @JsonKey(name: 'level')
  int? get level => throw _privateConstructorUsedError;
  @JsonKey(name: 'coinBalance')
  int? get coinBalance => throw _privateConstructorUsedError;
  @JsonKey(name: 'referral_code')
  String? get referralCode => throw _privateConstructorUsedError;
  @JsonKey(name: 'newActivity')
  bool? get newActivity => throw _privateConstructorUsedError;
  @JsonKey(name: 'newReward')
  bool? get newReward => throw _privateConstructorUsedError;
  @JsonKey(name: 'accountStatus')
  String? get accountStatus => throw _privateConstructorUsedError;
  @JsonKey(name: 'plan')
  String? get plan => throw _privateConstructorUsedError;
  @JsonKey(name: 'subscription_expires_at')
  String? get subscriptionExpiresAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'firstDeviceToken')
  String? get firstDeviceToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'secondDeviceToken')
  String? get secondDeviceToken => throw _privateConstructorUsedError;
  @JsonKey(name: 'status')
  String? get status => throw _privateConstructorUsedError;
  @JsonKey(name: 'role')
  String? get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'createdAt')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updatedAt')
  String? get updatedAt => throw _privateConstructorUsedError;

  /// Serializes this User to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserCopyWith<User> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCopyWith<$Res> {
  factory $UserCopyWith(User value, $Res Function(User) then) =
      _$UserCopyWithImpl<$Res, User>;
  @useResult
  $Res call(
      {@JsonKey(name: 'userId') int? userId,
      @JsonKey(name: 'id') int? id,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'profilePhoto') String? profilePhoto,
      @JsonKey(name: 'firstName') String? firstName,
      @JsonKey(name: 'lastName') String? lastName,
      @JsonKey(name: 'phoneNumber') String? phoneNumber,
      @JsonKey(name: 'gender') String? gender,
      @JsonKey(name: 'faculty') String? faculty,
      @JsonKey(name: 'university') String? university,
      @JsonKey(name: 'department') String? department,
      @JsonKey(name: 'faculty_id') int? facultyId,
      @JsonKey(name: 'university_id') int? universityId,
      @JsonKey(name: 'department_id') int? departmentId,
      @JsonKey(name: 'authType') String? authType,
      @JsonKey(name: 'level') int? level,
      @JsonKey(name: 'coinBalance') int? coinBalance,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'newActivity') bool? newActivity,
      @JsonKey(name: 'newReward') bool? newReward,
      @JsonKey(name: 'accountStatus') String? accountStatus,
      @JsonKey(name: 'plan') String? plan,
      @JsonKey(name: 'subscription_expires_at') String? subscriptionExpiresAt,
      @JsonKey(name: 'firstDeviceToken') String? firstDeviceToken,
      @JsonKey(name: 'secondDeviceToken') String? secondDeviceToken,
      @JsonKey(name: 'status') String? status,
      @JsonKey(name: 'role') String? role,
      @JsonKey(name: 'createdAt') String? createdAt,
      @JsonKey(name: 'updatedAt') String? updatedAt});
}

/// @nodoc
class _$UserCopyWithImpl<$Res, $Val extends User>
    implements $UserCopyWith<$Res> {
  _$UserCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? id = freezed,
    Object? email = freezed,
    Object? profilePhoto = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? gender = freezed,
    Object? faculty = freezed,
    Object? university = freezed,
    Object? department = freezed,
    Object? facultyId = freezed,
    Object? universityId = freezed,
    Object? departmentId = freezed,
    Object? authType = freezed,
    Object? level = freezed,
    Object? coinBalance = freezed,
    Object? referralCode = freezed,
    Object? newActivity = freezed,
    Object? newReward = freezed,
    Object? accountStatus = freezed,
    Object? plan = freezed,
    Object? subscriptionExpiresAt = freezed,
    Object? firstDeviceToken = freezed,
    Object? secondDeviceToken = freezed,
    Object? status = freezed,
    Object? role = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      faculty: freezed == faculty
          ? _value.faculty
          : faculty // ignore: cast_nullable_to_non_nullable
              as String?,
      university: freezed == university
          ? _value.university
          : university // ignore: cast_nullable_to_non_nullable
              as String?,
      department: freezed == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String?,
      facultyId: freezed == facultyId
          ? _value.facultyId
          : facultyId // ignore: cast_nullable_to_non_nullable
              as int?,
      universityId: freezed == universityId
          ? _value.universityId
          : universityId // ignore: cast_nullable_to_non_nullable
              as int?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as int?,
      authType: freezed == authType
          ? _value.authType
          : authType // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int?,
      coinBalance: freezed == coinBalance
          ? _value.coinBalance
          : coinBalance // ignore: cast_nullable_to_non_nullable
              as int?,
      referralCode: freezed == referralCode
          ? _value.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      newActivity: freezed == newActivity
          ? _value.newActivity
          : newActivity // ignore: cast_nullable_to_non_nullable
              as bool?,
      newReward: freezed == newReward
          ? _value.newReward
          : newReward // ignore: cast_nullable_to_non_nullable
              as bool?,
      accountStatus: freezed == accountStatus
          ? _value.accountStatus
          : accountStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      plan: freezed == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionExpiresAt: freezed == subscriptionExpiresAt
          ? _value.subscriptionExpiresAt
          : subscriptionExpiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      firstDeviceToken: freezed == firstDeviceToken
          ? _value.firstDeviceToken
          : firstDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      secondDeviceToken: freezed == secondDeviceToken
          ? _value.secondDeviceToken
          : secondDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserImplCopyWith<$Res> implements $UserCopyWith<$Res> {
  factory _$$UserImplCopyWith(
          _$UserImpl value, $Res Function(_$UserImpl) then) =
      __$$UserImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'userId') int? userId,
      @JsonKey(name: 'id') int? id,
      @JsonKey(name: 'email') String? email,
      @JsonKey(name: 'profilePhoto') String? profilePhoto,
      @JsonKey(name: 'firstName') String? firstName,
      @JsonKey(name: 'lastName') String? lastName,
      @JsonKey(name: 'phoneNumber') String? phoneNumber,
      @JsonKey(name: 'gender') String? gender,
      @JsonKey(name: 'faculty') String? faculty,
      @JsonKey(name: 'university') String? university,
      @JsonKey(name: 'department') String? department,
      @JsonKey(name: 'faculty_id') int? facultyId,
      @JsonKey(name: 'university_id') int? universityId,
      @JsonKey(name: 'department_id') int? departmentId,
      @JsonKey(name: 'authType') String? authType,
      @JsonKey(name: 'level') int? level,
      @JsonKey(name: 'coinBalance') int? coinBalance,
      @JsonKey(name: 'referral_code') String? referralCode,
      @JsonKey(name: 'newActivity') bool? newActivity,
      @JsonKey(name: 'newReward') bool? newReward,
      @JsonKey(name: 'accountStatus') String? accountStatus,
      @JsonKey(name: 'plan') String? plan,
      @JsonKey(name: 'subscription_expires_at') String? subscriptionExpiresAt,
      @JsonKey(name: 'firstDeviceToken') String? firstDeviceToken,
      @JsonKey(name: 'secondDeviceToken') String? secondDeviceToken,
      @JsonKey(name: 'status') String? status,
      @JsonKey(name: 'role') String? role,
      @JsonKey(name: 'createdAt') String? createdAt,
      @JsonKey(name: 'updatedAt') String? updatedAt});
}

/// @nodoc
class __$$UserImplCopyWithImpl<$Res>
    extends _$UserCopyWithImpl<$Res, _$UserImpl>
    implements _$$UserImplCopyWith<$Res> {
  __$$UserImplCopyWithImpl(_$UserImpl _value, $Res Function(_$UserImpl) _then)
      : super(_value, _then);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? id = freezed,
    Object? email = freezed,
    Object? profilePhoto = freezed,
    Object? firstName = freezed,
    Object? lastName = freezed,
    Object? phoneNumber = freezed,
    Object? gender = freezed,
    Object? faculty = freezed,
    Object? university = freezed,
    Object? department = freezed,
    Object? facultyId = freezed,
    Object? universityId = freezed,
    Object? departmentId = freezed,
    Object? authType = freezed,
    Object? level = freezed,
    Object? coinBalance = freezed,
    Object? referralCode = freezed,
    Object? newActivity = freezed,
    Object? newReward = freezed,
    Object? accountStatus = freezed,
    Object? plan = freezed,
    Object? subscriptionExpiresAt = freezed,
    Object? firstDeviceToken = freezed,
    Object? secondDeviceToken = freezed,
    Object? status = freezed,
    Object? role = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserImpl(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      profilePhoto: freezed == profilePhoto
          ? _value.profilePhoto
          : profilePhoto // ignore: cast_nullable_to_non_nullable
              as String?,
      firstName: freezed == firstName
          ? _value.firstName
          : firstName // ignore: cast_nullable_to_non_nullable
              as String?,
      lastName: freezed == lastName
          ? _value.lastName
          : lastName // ignore: cast_nullable_to_non_nullable
              as String?,
      phoneNumber: freezed == phoneNumber
          ? _value.phoneNumber
          : phoneNumber // ignore: cast_nullable_to_non_nullable
              as String?,
      gender: freezed == gender
          ? _value.gender
          : gender // ignore: cast_nullable_to_non_nullable
              as String?,
      faculty: freezed == faculty
          ? _value.faculty
          : faculty // ignore: cast_nullable_to_non_nullable
              as String?,
      university: freezed == university
          ? _value.university
          : university // ignore: cast_nullable_to_non_nullable
              as String?,
      department: freezed == department
          ? _value.department
          : department // ignore: cast_nullable_to_non_nullable
              as String?,
      facultyId: freezed == facultyId
          ? _value.facultyId
          : facultyId // ignore: cast_nullable_to_non_nullable
              as int?,
      universityId: freezed == universityId
          ? _value.universityId
          : universityId // ignore: cast_nullable_to_non_nullable
              as int?,
      departmentId: freezed == departmentId
          ? _value.departmentId
          : departmentId // ignore: cast_nullable_to_non_nullable
              as int?,
      authType: freezed == authType
          ? _value.authType
          : authType // ignore: cast_nullable_to_non_nullable
              as String?,
      level: freezed == level
          ? _value.level
          : level // ignore: cast_nullable_to_non_nullable
              as int?,
      coinBalance: freezed == coinBalance
          ? _value.coinBalance
          : coinBalance // ignore: cast_nullable_to_non_nullable
              as int?,
      referralCode: freezed == referralCode
          ? _value.referralCode
          : referralCode // ignore: cast_nullable_to_non_nullable
              as String?,
      newActivity: freezed == newActivity
          ? _value.newActivity
          : newActivity // ignore: cast_nullable_to_non_nullable
              as bool?,
      newReward: freezed == newReward
          ? _value.newReward
          : newReward // ignore: cast_nullable_to_non_nullable
              as bool?,
      accountStatus: freezed == accountStatus
          ? _value.accountStatus
          : accountStatus // ignore: cast_nullable_to_non_nullable
              as String?,
      plan: freezed == plan
          ? _value.plan
          : plan // ignore: cast_nullable_to_non_nullable
              as String?,
      subscriptionExpiresAt: freezed == subscriptionExpiresAt
          ? _value.subscriptionExpiresAt
          : subscriptionExpiresAt // ignore: cast_nullable_to_non_nullable
              as String?,
      firstDeviceToken: freezed == firstDeviceToken
          ? _value.firstDeviceToken
          : firstDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      secondDeviceToken: freezed == secondDeviceToken
          ? _value.secondDeviceToken
          : secondDeviceToken // ignore: cast_nullable_to_non_nullable
              as String?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserImpl implements _User {
  const _$UserImpl(
      {@JsonKey(name: 'userId') this.userId,
      @JsonKey(name: 'id') this.id,
      @JsonKey(name: 'email') this.email,
      @JsonKey(name: 'profilePhoto') this.profilePhoto,
      @JsonKey(name: 'firstName') this.firstName,
      @JsonKey(name: 'lastName') this.lastName,
      @JsonKey(name: 'phoneNumber') this.phoneNumber,
      @JsonKey(name: 'gender') this.gender,
      @JsonKey(name: 'faculty') this.faculty,
      @JsonKey(name: 'university') this.university,
      @JsonKey(name: 'department') this.department,
      @JsonKey(name: 'faculty_id') this.facultyId,
      @JsonKey(name: 'university_id') this.universityId,
      @JsonKey(name: 'department_id') this.departmentId,
      @JsonKey(name: 'authType') this.authType,
      @JsonKey(name: 'level') this.level,
      @JsonKey(name: 'coinBalance') this.coinBalance,
      @JsonKey(name: 'referral_code') this.referralCode,
      @JsonKey(name: 'newActivity') this.newActivity,
      @JsonKey(name: 'newReward') this.newReward,
      @JsonKey(name: 'accountStatus') this.accountStatus,
      @JsonKey(name: 'plan') this.plan,
      @JsonKey(name: 'subscription_expires_at') this.subscriptionExpiresAt,
      @JsonKey(name: 'firstDeviceToken') this.firstDeviceToken,
      @JsonKey(name: 'secondDeviceToken') this.secondDeviceToken,
      @JsonKey(name: 'status') this.status,
      @JsonKey(name: 'role') this.role,
      @JsonKey(name: 'createdAt') this.createdAt,
      @JsonKey(name: 'updatedAt') this.updatedAt});

  factory _$UserImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserImplFromJson(json);

  @override
  @JsonKey(name: 'userId')
  final int? userId;
  @override
  @JsonKey(name: 'id')
  final int? id;
  @override
  @JsonKey(name: 'email')
  final String? email;
  @override
  @JsonKey(name: 'profilePhoto')
  final String? profilePhoto;
  @override
  @JsonKey(name: 'firstName')
  final String? firstName;
  @override
  @JsonKey(name: 'lastName')
  final String? lastName;
  @override
  @JsonKey(name: 'phoneNumber')
  final String? phoneNumber;
  @override
  @JsonKey(name: 'gender')
  final String? gender;
  @override
  @JsonKey(name: 'faculty')
  final String? faculty;
  @override
  @JsonKey(name: 'university')
  final String? university;
  @override
  @JsonKey(name: 'department')
  final String? department;
  @override
  @JsonKey(name: 'faculty_id')
  final int? facultyId;
  @override
  @JsonKey(name: 'university_id')
  final int? universityId;
  @override
  @JsonKey(name: 'department_id')
  final int? departmentId;
  @override
  @JsonKey(name: 'authType')
  final String? authType;
  @override
  @JsonKey(name: 'level')
  final int? level;
  @override
  @JsonKey(name: 'coinBalance')
  final int? coinBalance;
  @override
  @JsonKey(name: 'referral_code')
  final String? referralCode;
  @override
  @JsonKey(name: 'newActivity')
  final bool? newActivity;
  @override
  @JsonKey(name: 'newReward')
  final bool? newReward;
  @override
  @JsonKey(name: 'accountStatus')
  final String? accountStatus;
  @override
  @JsonKey(name: 'plan')
  final String? plan;
  @override
  @JsonKey(name: 'subscription_expires_at')
  final String? subscriptionExpiresAt;
  @override
  @JsonKey(name: 'firstDeviceToken')
  final String? firstDeviceToken;
  @override
  @JsonKey(name: 'secondDeviceToken')
  final String? secondDeviceToken;
  @override
  @JsonKey(name: 'status')
  final String? status;
  @override
  @JsonKey(name: 'role')
  final String? role;
  @override
  @JsonKey(name: 'createdAt')
  final String? createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  final String? updatedAt;

  @override
  String toString() {
    return 'User(userId: $userId, id: $id, email: $email, profilePhoto: $profilePhoto, firstName: $firstName, lastName: $lastName, phoneNumber: $phoneNumber, gender: $gender, faculty: $faculty, university: $university, department: $department, facultyId: $facultyId, universityId: $universityId, departmentId: $departmentId, authType: $authType, level: $level, coinBalance: $coinBalance, referralCode: $referralCode, newActivity: $newActivity, newReward: $newReward, accountStatus: $accountStatus, plan: $plan, subscriptionExpiresAt: $subscriptionExpiresAt, firstDeviceToken: $firstDeviceToken, secondDeviceToken: $secondDeviceToken, status: $status, role: $role, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.profilePhoto, profilePhoto) ||
                other.profilePhoto == profilePhoto) &&
            (identical(other.firstName, firstName) ||
                other.firstName == firstName) &&
            (identical(other.lastName, lastName) ||
                other.lastName == lastName) &&
            (identical(other.phoneNumber, phoneNumber) ||
                other.phoneNumber == phoneNumber) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.faculty, faculty) || other.faculty == faculty) &&
            (identical(other.university, university) ||
                other.university == university) &&
            (identical(other.department, department) ||
                other.department == department) &&
            (identical(other.facultyId, facultyId) ||
                other.facultyId == facultyId) &&
            (identical(other.universityId, universityId) ||
                other.universityId == universityId) &&
            (identical(other.departmentId, departmentId) ||
                other.departmentId == departmentId) &&
            (identical(other.authType, authType) ||
                other.authType == authType) &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.coinBalance, coinBalance) ||
                other.coinBalance == coinBalance) &&
            (identical(other.referralCode, referralCode) ||
                other.referralCode == referralCode) &&
            (identical(other.newActivity, newActivity) ||
                other.newActivity == newActivity) &&
            (identical(other.newReward, newReward) ||
                other.newReward == newReward) &&
            (identical(other.accountStatus, accountStatus) ||
                other.accountStatus == accountStatus) &&
            (identical(other.plan, plan) || other.plan == plan) &&
            (identical(other.subscriptionExpiresAt, subscriptionExpiresAt) ||
                other.subscriptionExpiresAt == subscriptionExpiresAt) &&
            (identical(other.firstDeviceToken, firstDeviceToken) ||
                other.firstDeviceToken == firstDeviceToken) &&
            (identical(other.secondDeviceToken, secondDeviceToken) ||
                other.secondDeviceToken == secondDeviceToken) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hashAll([
        runtimeType,
        userId,
        id,
        email,
        profilePhoto,
        firstName,
        lastName,
        phoneNumber,
        gender,
        faculty,
        university,
        department,
        facultyId,
        universityId,
        departmentId,
        authType,
        level,
        coinBalance,
        referralCode,
        newActivity,
        newReward,
        accountStatus,
        plan,
        subscriptionExpiresAt,
        firstDeviceToken,
        secondDeviceToken,
        status,
        role,
        createdAt,
        updatedAt
      ]);

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      __$$UserImplCopyWithImpl<_$UserImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserImplToJson(
      this,
    );
  }
}

abstract class _User implements User {
  const factory _User(
      {@JsonKey(name: 'userId') final int? userId,
      @JsonKey(name: 'id') final int? id,
      @JsonKey(name: 'email') final String? email,
      @JsonKey(name: 'profilePhoto') final String? profilePhoto,
      @JsonKey(name: 'firstName') final String? firstName,
      @JsonKey(name: 'lastName') final String? lastName,
      @JsonKey(name: 'phoneNumber') final String? phoneNumber,
      @JsonKey(name: 'gender') final String? gender,
      @JsonKey(name: 'faculty') final String? faculty,
      @JsonKey(name: 'university') final String? university,
      @JsonKey(name: 'department') final String? department,
      @JsonKey(name: 'faculty_id') final int? facultyId,
      @JsonKey(name: 'university_id') final int? universityId,
      @JsonKey(name: 'department_id') final int? departmentId,
      @JsonKey(name: 'authType') final String? authType,
      @JsonKey(name: 'level') final int? level,
      @JsonKey(name: 'coinBalance') final int? coinBalance,
      @JsonKey(name: 'referral_code') final String? referralCode,
      @JsonKey(name: 'newActivity') final bool? newActivity,
      @JsonKey(name: 'newReward') final bool? newReward,
      @JsonKey(name: 'accountStatus') final String? accountStatus,
      @JsonKey(name: 'plan') final String? plan,
      @JsonKey(name: 'subscription_expires_at')
      final String? subscriptionExpiresAt,
      @JsonKey(name: 'firstDeviceToken') final String? firstDeviceToken,
      @JsonKey(name: 'secondDeviceToken') final String? secondDeviceToken,
      @JsonKey(name: 'status') final String? status,
      @JsonKey(name: 'role') final String? role,
      @JsonKey(name: 'createdAt') final String? createdAt,
      @JsonKey(name: 'updatedAt') final String? updatedAt}) = _$UserImpl;

  factory _User.fromJson(Map<String, dynamic> json) = _$UserImpl.fromJson;

  @override
  @JsonKey(name: 'userId')
  int? get userId;
  @override
  @JsonKey(name: 'id')
  int? get id;
  @override
  @JsonKey(name: 'email')
  String? get email;
  @override
  @JsonKey(name: 'profilePhoto')
  String? get profilePhoto;
  @override
  @JsonKey(name: 'firstName')
  String? get firstName;
  @override
  @JsonKey(name: 'lastName')
  String? get lastName;
  @override
  @JsonKey(name: 'phoneNumber')
  String? get phoneNumber;
  @override
  @JsonKey(name: 'gender')
  String? get gender;
  @override
  @JsonKey(name: 'faculty')
  String? get faculty;
  @override
  @JsonKey(name: 'university')
  String? get university;
  @override
  @JsonKey(name: 'department')
  String? get department;
  @override
  @JsonKey(name: 'faculty_id')
  int? get facultyId;
  @override
  @JsonKey(name: 'university_id')
  int? get universityId;
  @override
  @JsonKey(name: 'department_id')
  int? get departmentId;
  @override
  @JsonKey(name: 'authType')
  String? get authType;
  @override
  @JsonKey(name: 'level')
  int? get level;
  @override
  @JsonKey(name: 'coinBalance')
  int? get coinBalance;
  @override
  @JsonKey(name: 'referral_code')
  String? get referralCode;
  @override
  @JsonKey(name: 'newActivity')
  bool? get newActivity;
  @override
  @JsonKey(name: 'newReward')
  bool? get newReward;
  @override
  @JsonKey(name: 'accountStatus')
  String? get accountStatus;
  @override
  @JsonKey(name: 'plan')
  String? get plan;
  @override
  @JsonKey(name: 'subscription_expires_at')
  String? get subscriptionExpiresAt;
  @override
  @JsonKey(name: 'firstDeviceToken')
  String? get firstDeviceToken;
  @override
  @JsonKey(name: 'secondDeviceToken')
  String? get secondDeviceToken;
  @override
  @JsonKey(name: 'status')
  String? get status;
  @override
  @JsonKey(name: 'role')
  String? get role;
  @override
  @JsonKey(name: 'createdAt')
  String? get createdAt;
  @override
  @JsonKey(name: 'updatedAt')
  String? get updatedAt;

  /// Create a copy of User
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserImplCopyWith<_$UserImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
