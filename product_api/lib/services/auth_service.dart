import 'package:product_api/database/database.dart';
import 'package:product_api/models/auth.dart';

class AuthService {
  final AppDatabase _db = AppDatabase.instance;

  List<Auth> getAll() => List<Auth>.from(_db.auths);

  Auth? getById(String id) {
    for (final auth in _db.auths) {
      if (auth.id == id) {
        return auth;
      }
    }
    return null;
  }

  Auth? getByEmail(String email) {
    final normalizedEmail = email.trim().toLowerCase();
    for (final auth in _db.auths) {
      if (auth.email.trim().toLowerCase() == normalizedEmail) {
        return auth;
      }
    }
    return null;
  }

  Auth create(Auth auth) {
    final id = auth.id ?? 'auth-${DateTime.now().microsecondsSinceEpoch}';
    final created = auth.copyWith(id: id);
    _db.auths.add(created);
    return created;
  }

  Auth? update(String id, Auth auth) {
    for (var index = 0; index < _db.auths.length; index++) {
      if (_db.auths[index].id == id) {
        final updated = auth.copyWith(id: id);
        _db.auths[index] = updated;
        return updated;
      }
    }
    return null;
  }

  bool delete(String id) {
    final index = _db.auths.indexWhere((auth) => auth.id == id);
    if (index == -1) {
      return false;
    }
    _db.auths.removeAt(index);
    return true;
  }
}
