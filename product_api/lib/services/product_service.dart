import 'package:product_api/database/database.dart';
import 'package:product_api/models/product.dart';
class ProductService {
  final AppDatabase _db = AppDatabase.instance;
  List<Product> getAll() => List<Product>.from(_db.products);
  Product? getById(String id) {
    for (final product in _db.products) {
      if (product.id == id) {
        return product;
      }
    }
    return null;
  }
  Product create(Product product) {
    final id = product.id ?? 'prod-${DateTime.now().microsecondsSinceEpoch}';
    final created = product.copyWith(id: id);
    _db.products.add(created);
    return created;
  }
  Product? update(String id, Product product) {
    for (var index = 0; index < _db.products.length; index++) {
      if (_db.products[index].id == id) {
        final updated = product.copyWith(id: id);
        _db.products[index] = updated;
        return updated;
      }
    }
    return null;
  }
  bool delete(String id) {
    final index = _db.products.indexWhere((product) => product.id == id);
    if (index == -1) {
      return false;
    }
    _db.products.removeAt(index);
    return true;
  }
}
