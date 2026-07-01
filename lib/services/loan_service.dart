import '../database/database_helper.dart';
import '../models/loan.dart';

class LoanService {
  Future<int> addLoan(Loan loan) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('loans', loan.toMap());
  }

  Future<List<Loan>> getLoans(int accountId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'loans',
      where: 'accountId = ?',
      whereArgs: [accountId],
      orderBy: 'id DESC',
    );

    return result.map((e) => Loan.fromMap(e)).toList();
  }

  Future<Loan?> getActiveLoan(int accountId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'loans',
      where: 'accountId = ? AND isActive = ?',
      whereArgs: [accountId, 1],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return Loan.fromMap(result.first);
  }

  Future<Loan?> getLoanById(int id) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'loans',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return Loan.fromMap(result.first);
  }

  Future<int> updateLoan(Loan loan) async {
    final db = await DatabaseHelper.instance.database;

    return await db.update(
      'loans',
      loan.toMap(),
      where: 'id = ?',
      whereArgs: [loan.id],
    );
  }

  Future<void> closeLoan(int loanId) async {
    final db = await DatabaseHelper.instance.database;

    await db.update(
      'loans',
      {'isActive': 0},
      where: 'id = ?',
      whereArgs: [loanId],
    );
  }

  Future<List<Loan>> getAllLoans() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('loans');

    return result.map((e) => Loan.fromMap(e)).toList();
  }
}
