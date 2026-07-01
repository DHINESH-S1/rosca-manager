import '../database/database_helper.dart';
import '../models/payment.dart';

class PaymentService {
  Future<int> addPayment(Payment payment) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('payments', payment.toMap());
  }

  Future<List<Payment>> getPayments(int accountId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'payments',
      where: 'accountId = ?',
      whereArgs: [accountId],
      orderBy: 'weekNumber',
    );

    return result.map((e) => Payment.fromMap(e)).toList();
  }

  Future<List<Payment>> getAllPayments() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('payments', orderBy: 'weekNumber');

    return result.map((e) => Payment.fromMap(e)).toList();
  }

  Future<double> getTotalFine() async {
    final payments = await getAllPayments();

    return payments.fold<double>(0.0, (sum, item) => sum + item.fine);
  }

  Future<int> updatePayment(Payment payment) async {
    final db = await DatabaseHelper.instance.database;

    return await db.update(
      'payments',
      payment.toMap(),
      where: 'id = ?',
      whereArgs: [payment.id],
    );
  }

  Future<void> create54Weeks(int accountId) async {
    for (int i = 1; i <= 54; i++) {
      await addPayment(Payment(accountId: accountId, weekNumber: i));
    }
  }
}
