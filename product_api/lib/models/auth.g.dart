// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Auth _$AuthFromJson(Map<String, dynamic> json) => Auth(
  email: json['email'] as String,
  password: json['password'] as String,
  id: json['id'] as String?,
  userId: json['userId'] as String?,
  token: json['token'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$AuthToJson(Auth instance) => <String, dynamic>{
  'id': instance.id,
  'email': instance.email,
  'password': instance.password,
  'userId': instance.userId,
  'token': instance.token,
  'createdAt': instance.createdAt?.toIso8601String(),
};
