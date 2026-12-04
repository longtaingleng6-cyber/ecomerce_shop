import 'package:product_api/database/database.dart';
import 'package:product_api/models/cart.dart';

class CartService {
  final AppDatabase _db = AppDatabase.instance;

  List<Cart> getAll() => List<Cart>.from(_db.carts);

  Cart? getById(String id) {
    for (final cart in _db.carts) {
      if (cart.id == id) {
        return cart;
      }
    }
    return null;
  }

  Cart create(Cart cart) {
    final id = cart.id ?? 'cart-${DateTime.now().microsecondsSinceEpoch}';
    final created = cart.copyWith(id: id);
    _db.carts.add(created);
    return created;
  }

  Cart? update(String id, Cart cart) {
    for (var index = 0; index < _db.carts.length; index++) {
      if (_db.carts[index].id == id) {
        final updated = cart.copyWith(id: id);
        _db.carts[index] = updated;
        return updated;
      }
    }
    return null;
  }

  bool delete(String id) {
    final index = _db.carts.indexWhere((cart) => cart.id == id);
    if (index == -1) {
      return false;
    }
    _db.carts.removeAt(index);
    return true;
  }
}
