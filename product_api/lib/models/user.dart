import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';
@JsonSerializable()
class User {
  User({
    required this.name,
    required this.email,
    this.id,
    this.phone,
    this.address,
    this.createdAt,
  });
  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  final String? id;
  final String name;
  final String email;
  final String? phone;
  final String? address;
  final DateTime? createdAt;
  Map<String, dynamic> toJson() => _$UserToJson(this);
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? address,
    DateTime? createdAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
