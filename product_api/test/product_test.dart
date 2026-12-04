import 'package:product_api/models/product.dart';
import 'package:product_api/services/product_service.dart';
import 'package:test/test.dart';

void main() {
  group('Product model', () {
    test('serializes and deserializes from JSON', () {
      final product = Product(
        id: 'prod-42',
        name: 'Gaming Monitor',
        description: '27 inch 144Hz monitor',
        price: 399.99,
        stock: 12,
      );

      final json = product.toJson();
      final parsed = Product.fromJson(json);

      expect(parsed.id, 'prod-42');
      expect(parsed.name, 'Gaming Monitor');
      expect(parsed.price, 399.99);
      expect(parsed.stock, 12);
    });
  });

  group('Product service', () {
    test('creates and retrieves a product', () {
      final service = ProductService();
      final created = service.create(
        Product(
          name: 'Webcam',
          description: '4K webcam',
          price: 149.5,
          stock: 8,
        ),
      );

      expect(service.getById(created.id!), isNotNull);
      expect(service.getById(created.id!)!.name, 'Webcam');
    });
  });
}
