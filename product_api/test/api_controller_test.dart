import 'package:product_api/models/order.dart';
import 'package:product_api/models/payment.dart';
import 'package:product_api/models/user.dart';
import 'package:product_api/services/order_service.dart';
import 'package:product_api/services/payment_service.dart';
import 'package:product_api/services/user_service.dart';
import 'package:test/test.dart';

void main() {
  group('Controller services', () {
    test('user service can create and fetch users', () {
      final service = UserService();
      final created = service.create(
        User(
          name: 'Charlie Brown',
          email: 'charlie@example.com',
          phone: '+1 555 010 333',
          address: 'Somewhere',
        ),
      );

      expect(created.id, isNotNull);
      expect(service.getById(created.id!), isNotNull);
    });

    test('order service can create and fetch orders', () {
      final service = OrderService();
      final created = service.create(
        Order(
          userId: 'user-1',
          productIds: ['prod-2'],
          totalAmount: 39.99,
        ),
      );

      expect(created.id, isNotNull);
      expect(service.getById(created.id!), isNotNull);
    });

    test('payment service can create and fetch payments', () {
      final service = PaymentService();
      final created = service.create(
        Payment(
          orderId: 'order-1',
          userId: 'user-1',
          amount: 125,
          paymentMethod: 'wallet',
        ),
      );

      expect(created.id, isNotNull);
      expect(service.getById(created.id!), isNotNull);
    });
  });
}
