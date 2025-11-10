// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response.freezed.dart';
part 'login_response.g.dart';

@freezed
class LoginResponse with _$LoginResponse {
  const factory LoginResponse({
    @JsonKey(name: 'success') bool? statusCode,
    @JsonKey(name: 'message') String? statusDescription,
    @JsonKey(name: 'data') Data? data,
  }) = _LoginResponse;

  factory LoginResponse.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseFromJson(json);
}

@freezed
class Data with _$Data {
  const factory Data({
    @JsonKey(name: 'user') User? user,
    @JsonKey(name: 'registrationProgress') String? registrationProgress,
    @JsonKey(name: 'authType') String? authType,
    @JsonKey(name: 'token') String? token,
  }) = _Data;

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);
}

@freezed
class User with _$User {
  const factory User({
    @JsonKey(name: 'userId') int? userId,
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
    @JsonKey(name: 'updatedAt') String? updatedAt,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}
