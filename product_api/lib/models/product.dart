import 'package:json_annotation/json_annotation.dart';

part 'product.g.dart';
@JsonSerializable()
class Product {
  Product({
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    this.id,
  });
  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
  final String? id;
  final String name;
  final String description;
  final double price;
  final int stock;
  Map<String, dynamic> toJson() => _$ProductToJson(this);
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? stock,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      stock: stock ?? this.stock,
    );
  }
}
