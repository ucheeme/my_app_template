// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginResponseImpl _$$LoginResponseImplFromJson(Map<String, dynamic> json) =>
    _$LoginResponseImpl(
      statusCode: json['success'] as bool?,
      statusDescription: json['message'] as String?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$LoginResponseImplToJson(_$LoginResponseImpl instance) =>
    <String, dynamic>{
      'success': instance.statusCode,
      'message': instance.statusDescription,
      'data': instance.data,
    };

_$DataImpl _$$DataImplFromJson(Map<String, dynamic> json) => _$DataImpl(
      user: json['user'] == null
          ? null
          : User.fromJson(json['user'] as Map<String, dynamic>),
      registrationProgress: json['registrationProgress'] as String?,
      authType: json['authType'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$DataImplToJson(_$DataImpl instance) =>
    <String, dynamic>{
      'user': instance.user,
      'registrationProgress': instance.registrationProgress,
      'authType': instance.authType,
      'token': instance.token,
    };

_$UserImpl _$$UserImplFromJson(Map<String, dynamic> json) => _$UserImpl(
      userId: (json['userId'] as num?)?.toInt(),
      id: (json['id'] as num?)?.toInt(),
      email: json['email'] as String?,
      profilePhoto: json['profilePhoto'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      gender: json['gender'] as String?,
      faculty: json['faculty'] as String?,
      university: json['university'] as String?,
      department: json['department'] as String?,
      facultyId: (json['faculty_id'] as num?)?.toInt(),
      universityId: (json['university_id'] as num?)?.toInt(),
      departmentId: (json['department_id'] as num?)?.toInt(),
      authType: json['authType'] as String?,
      level: (json['level'] as num?)?.toInt(),
      coinBalance: (json['coinBalance'] as num?)?.toInt(),
      referralCode: json['referral_code'] as String?,
      newActivity: json['newActivity'] as bool?,
      newReward: json['newReward'] as bool?,
      accountStatus: json['accountStatus'] as String?,
      plan: json['plan'] as String?,
      subscriptionExpiresAt: json['subscription_expires_at'] as String?,
      firstDeviceToken: json['firstDeviceToken'] as String?,
      secondDeviceToken: json['secondDeviceToken'] as String?,
      status: json['status'] as String?,
      role: json['role'] as String?,
      createdAt: json['createdAt'] as String?,
      updatedAt: json['updatedAt'] as String?,
    );

Map<String, dynamic> _$$UserImplToJson(_$UserImpl instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'id': instance.id,
      'email': instance.email,
      'profilePhoto': instance.profilePhoto,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'phoneNumber': instance.phoneNumber,
      'gender': instance.gender,
      'faculty': instance.faculty,
      'university': instance.university,
      'department': instance.department,
      'faculty_id': instance.facultyId,
      'university_id': instance.universityId,
      'department_id': instance.departmentId,
      'authType': instance.authType,
      'level': instance.level,
      'coinBalance': instance.coinBalance,
      'referral_code': instance.referralCode,
      'newActivity': instance.newActivity,
      'newReward': instance.newReward,
      'accountStatus': instance.accountStatus,
      'plan': instance.plan,
      'subscription_expires_at': instance.subscriptionExpiresAt,
      'firstDeviceToken': instance.firstDeviceToken,
      'secondDeviceToken': instance.secondDeviceToken,
      'status': instance.status,
      'role': instance.role,
      'createdAt': instance.createdAt,
      'updatedAt': instance.updatedAt,
    };
