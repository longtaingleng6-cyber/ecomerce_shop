import 'package:json_annotation/json_annotation.dart';
part 'order.g.dart';
@JsonSerializable()
class Order {
  Order({
    required this.userId,
    required this.totalAmount,
    this.id,
    this.productIds = const <String>[],
    this.items = const <OrderItem>[],
    this.status = 'pending',
    this.createdAt,
  });
  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);
  final String? id;
  final String userId;
  final List<String> productIds;
  final List<OrderItem> items;
  final double totalAmount;
  final String status;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$OrderToJson(this);
  Order copyWith({
    String? id,
    String? userId,
    List<String>? productIds,
    List<OrderItem>? items,
    double? totalAmount,
    String? status,
    DateTime? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      productIds: productIds ?? this.productIds,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

@JsonSerializable()
class OrderItem {
  OrderItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });
  factory OrderItem.fromJson(Map<String, dynamic> json) =>
      _$OrderItemFromJson(json);
  final String productId;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  Map<String, dynamic> toJson() => _$OrderItemToJson(this);
  OrderItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
    double? totalPrice,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}
