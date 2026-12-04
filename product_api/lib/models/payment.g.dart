// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Payment _$PaymentFromJson(Map<String, dynamic> json) => Payment(
  orderId: json['orderId'] as String,
  userId: json['userId'] as String,
  amount: (json['amount'] as num).toDouble(),
  id: json['id'] as String?,
  status: json['status'] as String? ?? 'pending',
  paymentMethod: json['paymentMethod'] as String? ?? 'card',
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PaymentToJson(Payment instance) => <String, dynamic>{
  'id': instance.id,
  'orderId': instance.orderId,
  'userId': instance.userId,
  'amount': instance.amount,
  'status': instance.status,
  'paymentMethod': instance.paymentMethod,
  'createdAt': instance.createdAt?.toIso8601String(),
};
