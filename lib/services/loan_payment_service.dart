import '../database/database_helper.dart';
import '../models/loan_payment.dart';

class LoanPaymentService {
  Future<int> addPayment(LoanPayment payment) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('loan_payments', payment.toMap());
  }

  Future<List<LoanPayment>> getPayments(int loanId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'loan_payments',
      where: 'loanId = ?',
      whereArgs: [loanId],
      orderBy: 'id DESC',
    );

    return result.map((e) => LoanPayment.fromMap(e)).toList();
  }
}
