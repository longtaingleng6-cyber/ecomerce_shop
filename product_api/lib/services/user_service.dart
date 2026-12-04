import 'package:product_api/database/database.dart';
import 'package:product_api/models/user.dart';
class UserService {
  final AppDatabase _db = AppDatabase.instance;
  List<User> getAll() => List<User>.from(_db.users);
  User? getById(String id) {
    for (final user in _db.users) {
      if (user.id == id) {
        return user;
      }
    }
    return null;
  }
  User create(User user) {
    final id = user.id ?? 'user-${DateTime.now().microsecondsSinceEpoch}';
    final created = user.copyWith(id: id);
    _db.users.add(created);
    return created;
  }
  User? update(String id, User user) {
    for (var index = 0; index < _db.users.length; index++) {
      if (_db.users[index].id == id) {
        final updated = user.copyWith(id: id);
        _db.users[index] = updated;
        return updated;
      }
    }
    return null;
  }
  bool delete(String id) {
    final index = _db.users.indexWhere((user) => user.id == id);
    if (index == -1) {
      return false;
    }
    _db.users.removeAt(index);
    return true;
  }
}
