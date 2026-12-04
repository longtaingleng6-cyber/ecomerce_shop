import 'package:product_api/models/auth.dart';
import 'package:product_api/models/cart.dart';
import 'package:product_api/models/order.dart';
import 'package:product_api/models/payment.dart';
import 'package:product_api/models/product.dart';
import 'package:product_api/models/user.dart';

class AppDatabase {
  AppDatabase._internal() {
    seed();
  }

  static final AppDatabase instance = AppDatabase._internal();
  final List<Product> products = [];
  final List<User> users = [];
  final List<Order> orders = [];
  final List<Payment> payments = [];
  final List<Cart> carts = [];
  final List<Auth> auths = [];

  void seed() {
    if (products.isNotEmpty) {
      return;
    }

    products.addAll([
      Product(
        id: 'prod-1',
        name: 'Laptop Pro 14',
        description: 'Lightweight performance laptop',
        price: 1299.99,
        stock: 18,
      ),
      Product(
        id: 'prod-2',
        name: 'Wireless Mouse',
        description: 'Ergonomic wireless mouse',
        price: 39.99,
        stock: 75,
      ),
      Product(
        id: 'prod-3',
        name: 'Mechanical Keyboard',
        description: 'Full-size mechanical keyboard',
        price: 89.5,
        stock: 42,
      ),
    ]);

    users.addAll([
      User(
        id: 'user-1',
        name: 'Long Taingleng',
        email: 'longtaingleng@gmail.com',
        phone: '0883885441',
        address: '123 Main St, Seattle, WA',
        createdAt: DateTime.now().subtract(const Duration(days: 30)),
      ),
      User(
        id: 'user-2',
        name: 'Eng Sopheak',
        email: 'engsopheak@gmail.com',
        phone: '0555010202',
        address: '456 Oak Ave, Austin, TX',
        createdAt: DateTime.now().subtract(const Duration(days: 12)),
      ),
      User(
        id: 'user-3',
        name: 'Eng Chantey',
        email: 'chantey44@gmail.com',
        phone: '0975643123',
        address: 'Tol Sangkae',
        createdAt: DateTime.now().subtract(const Duration(days: 24)),
      ),
    ]);

    orders.addAll([
      Order(
        id: 'order-1',
        userId: 'user-1',
        productIds: ['prod-1', 'prod-2'],
        totalAmount: 1339.98,
        status: 'paid',
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
    ]);

    payments.addAll([
      Payment(
        id: 'pay-1',
        orderId: 'order-1',
        userId: 'user-1',
        amount: 1339.98,
        status: 'completed',
        createdAt: DateTime.now().subtract(const Duration(days: 4)),
      ),
    ]);

    carts.addAll([
      Cart(
        id: 'cart-1',
        userId: 'user-1',
        items: [
          CartItem(
            productId: 'prod-1',
            quantity: 1,
            unitPrice: 1299.99,
            totalPrice: 1299.99,
          ),
        ],
        totalAmount: 1299.99,
        status: 'active',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);

    auths.addAll([
      Auth(
        id: 'auth-1',
        email: 'longtaingleng@gmail.com',
        password: 'demo-password',
        userId: 'user-1',
        token: 'demo-token',
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    ]);
  }
}
