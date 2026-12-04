import 'package:json_annotation/json_annotation.dart';

part 'cart.g.dart';

@JsonSerializable()
class Cart {
  Cart({
    required this.userId,
    this.id,
    List<CartItem>? items,
    this.totalAmount = 0,
    this.status = 'active',
    this.createdAt,
  }) : items = items ?? const <CartItem>[];

  factory Cart.fromJson(Map<String, dynamic> json) => _$CartFromJson(json);

  final String? id;
  final String userId;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$CartToJson(this);

  Cart copyWith({
    String? id,
    String? userId,
    List<CartItem>? items,
    double? totalAmount,
    String? status,
    DateTime? createdAt,
  }) {
    return Cart(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

@JsonSerializable()
class CartItem {
  CartItem({
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) =>
      _$CartItemFromJson(json);

  final String productId;
  final int quantity;
  final double unitPrice;
  final double totalPrice;

  Map<String, dynamic> toJson() => _$CartItemToJson(this);

  CartItem copyWith({
    String? productId,
    int? quantity,
    double? unitPrice,
    double? totalPrice,
  }) {
    return CartItem(
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}
