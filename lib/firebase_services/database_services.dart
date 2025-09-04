import 'package:firebase_database/firebase_database.dart';

class DatabaseService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
  }
  Future<void> createCustomer(String userId, String customerName) async {
    try {
      String customerId = _database
          .child('users')
          .child(userId)
          .child('customers')
          .push()
          .key!;
      await _database.child('users').child(userId).child('customers').child(
          customerId).set({
        'name': customerName,
        'createdAt': _formatDate(DateTime.now()),
        'totalBalance': 0.0,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addCustomer(String userId, String customerName) async {
    return createCustomer(userId, customerName);
  }

  Future<void> updateRecord(String userId, String customerId, String recordId,
      String description, double amount) async {
    try {
      await _database.child('users').child(userId).child('customers').child(
          customerId).child('records').child(recordId).update({
        'description': description,
        'amount': amount,
      });

      // Update total balance
      DataSnapshot snapshot = await _database
          .child('users')
          .child(userId)
          .child('customers')
          .child(customerId)
          .child('records')
          .get();
      double totalBalance = 0.0;
      if (snapshot.exists) {
        Map<dynamic, dynamic> records = snapshot.value as Map<dynamic, dynamic>;
        records.forEach((key, value) {
          totalBalance += (value['amount'] ?? 0.0).toDouble();
        });
      }

      await _database.child('users').child(userId).child('customers').child(
          customerId).update({
        'totalBalance': totalBalance,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateCustomer(String userId, String customerId,
      String newName) async {
    try {
      await _database.child('users').child(userId).child('customers').child(
          customerId).update({
        'name': newName,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addRecord(String userId, String customerId, String description,
      double amount) async {
    try {
      String recordId = _database
          .child('users')
          .child(userId)
          .child('customers')
          .child(customerId)
          .child('records')
          .push()
          .key!;
      await _database.child('users').child(userId).child('customers').child(
          customerId).child('records').child(recordId).set({
        'description': description,
        'amount': amount,
        'createdAt':  _formatDate(DateTime.now()),
      });

      // Update total balance
      DataSnapshot snapshot = await _database
          .child('users')
          .child(userId)
          .child('customers')
          .child(customerId)
          .child('records')
          .get();
      double totalBalance = 0.0;
      if (snapshot.exists) {
        Map<dynamic, dynamic> records = snapshot.value as Map<dynamic, dynamic>;
        records.forEach((key, value) {
          totalBalance += (value['amount'] ?? 0.0).toDouble();
        });
      }

      await _database.child('users').child(userId).child('customers').child(
          customerId).update({
        'totalBalance': totalBalance,
      });
    } catch (e) {
      rethrow;
    }
  }

  Stream<DatabaseEvent> getCustomers(String userId) {
    return _database
        .child('users')
        .child(userId)
        .child('customers')
        .onValue;
  }

  Stream<DatabaseEvent> getRecords(String userId, String customerId) {
    return _database
        .child('users')
        .child(userId)
        .child('customers')
        .child(customerId)
        .child('records')
        .onValue;
  }

  Future<void> deleteCustomer(String userId, String customerId) async {
    try {
      await _database.child('users').child(userId).child('customers').child(
          customerId).remove();
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteRecord(String userId, String customerId,
      String recordId) async {
    try {
      await _database.child('users').child(userId).child('customers').child(
          customerId).child('records').child(recordId).remove();

      // Update total balance
      DataSnapshot snapshot = await _database
          .child('users')
          .child(userId)
          .child('customers')
          .child(customerId)
          .child('records')
          .get();
      double totalBalance = 0.0;
      if (snapshot.exists) {
        Map<dynamic, dynamic> records = snapshot.value as Map<dynamic, dynamic>;
        records.forEach((key, value) {
          totalBalance += (value['amount'] ?? 0.0).toDouble();
        });
      }

      await _database.child('users').child(userId).child('customers').child(
          customerId).update({
        'totalBalance': totalBalance,
      });
    } catch (e) {
      rethrow;
    }
  }
}
