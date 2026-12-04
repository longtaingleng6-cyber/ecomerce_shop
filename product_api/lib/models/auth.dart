import 'package:json_annotation/json_annotation.dart';

part 'auth.g.dart';

@JsonSerializable()
class Auth {
  Auth({
    required this.email,
    required this.password,
    this.id,
    this.userId,
    this.token,
    this.createdAt,
  });

  factory Auth.fromJson(Map<String, dynamic> json) => _$AuthFromJson(json);

  final String? id;
  final String email;
  final String password;
  final String? userId;
  final String? token;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$AuthToJson(this);

  Auth copyWith({
    String? id,
    String? email,
    String? password,
    String? userId,
    String? token,
    DateTime? createdAt,
  }) {
    return Auth(
      id: id ?? this.id,
      email: email ?? this.email,
      password: password ?? this.password,
      userId: userId ?? this.userId,
      token: token ?? this.token,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
