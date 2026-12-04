import 'package:product_api/database/database.dart';
import 'package:product_api/models/order.dart';
class OrderService {
  final AppDatabase _db = AppDatabase.instance;
  List<Order> getAll() => List<Order>.from(_db.orders);
  Order? getById(String id) {
    for (final order in _db.orders) {
      if (order.id == id) {
        return order;
      }
    }
    return null;
  }
  Order create(Order order) {
    final id = order.id ?? 'order-${DateTime.now().microsecondsSinceEpoch}';
    final created = order.copyWith(id: id);
    _db.orders.add(created);
    return created;
  }
  Order? update(String id, Order order) {
    for (var index = 0; index < _db.orders.length; index++) {
      if (_db.orders[index].id == id) {
        final updated = order.copyWith(id: id);
        _db.orders[index] = updated;
        return updated;
      }
    }
    return null;
  }
  bool delete(String id) {
    final index = _db.orders.indexWhere((order) => order.id == id);
    if (index == -1) {
      return false;
    }
    _db.orders.removeAt(index);
    return true;
  }
}
