import 'package:product_api/database/database.dart';
import 'package:product_api/models/payment.dart';
class PaymentService {
  final AppDatabase _db = AppDatabase.instance;
  List<Payment> getAll() => List<Payment>.from(_db.payments);
  Payment? getById(String id) {
    for (final payment in _db.payments) {
      if (payment.id == id) {
        return payment;
      }
    }
    return null;
  }
  Payment create(Payment payment) {
    final id = payment.id ?? 'pay-${DateTime.now().microsecondsSinceEpoch}';
    final created = payment.copyWith(id: id);
    _db.payments.add(created);
    return created;
  }
  Payment? update(String id, Payment payment) {
    for (var index = 0; index < _db.payments.length; index++) {
      if (_db.payments[index].id == id) {
        final updated = payment.copyWith(id: id);
        _db.payments[index] = updated;
        return updated;
      }
    }
    return null;
  }

  bool delete(String id) {
    final index = _db.payments.indexWhere((payment) => payment.id == id);
    if (index == -1) {
      return false;
    }
    _db.payments.removeAt(index);
    return true;
  }
}
