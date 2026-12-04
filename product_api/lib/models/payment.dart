import 'package:json_annotation/json_annotation.dart';

part 'payment.g.dart';
@JsonSerializable()
class Payment {
  Payment({
    required this.orderId,
    required this.userId,
    required this.amount,
    this.id,
    this.status = 'pending',
    this.paymentMethod = 'card',
    this.createdAt,
  });
  factory Payment.fromJson(Map<String, dynamic> json) =>
      _$PaymentFromJson(json);
  final String? id;
  final String orderId;
  final String userId;
  final double amount;
  final String status;
  final String paymentMethod;
  final DateTime? createdAt;
  Map<String, dynamic> toJson() => _$PaymentToJson(this);
  Payment copyWith({
    String? id,
    String? orderId,
    String? userId,
    double? amount,
    String? status,
    String? paymentMethod,
    DateTime? createdAt,
  }) {
    return Payment(
      id: id ?? this.id,
      orderId: orderId ?? this.orderId,
      userId: userId ?? this.userId,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
