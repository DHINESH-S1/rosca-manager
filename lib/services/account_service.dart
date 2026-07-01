import '../database/database_helper.dart';
import '../models/account.dart';

class AccountService {
  Future<int> addAccount(Account account) async {
    final db = await DatabaseHelper.instance.database;

    return await db.insert('accounts', account.toMap());
  }

  Future<List<Account>> getAccounts(int memberId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'accounts',
      where: 'memberId = ?',
      whereArgs: [memberId],
    );

    return result.map((e) => Account.fromMap(e)).toList();
  }

  Future<List<Account>> getAccountsByMemberId(int memberId) async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query(
      'accounts',
      where: 'memberId = ?',
      whereArgs: [memberId],
      orderBy: 'accountNumber',
    );

    return result.map((e) => Account.fromMap(e)).toList();
  }

  Future<List<Account>> getAllAccounts() async {
    final db = await DatabaseHelper.instance.database;

    final result = await db.query('accounts', orderBy: 'memberId');

    return result.map((e) => Account.fromMap(e)).toList();
  }

  Future<int> deleteAccount(int id) async {
    final db = await DatabaseHelper.instance.database;

    return await db.delete('accounts', where: 'id = ?', whereArgs: [id]);
  }

  Future<int> updateAccount(Account account) async {
    final db = await DatabaseHelper.instance.database;

    return await db.update(
      'accounts',
      account.toMap(),
      where: 'id = ?',
      whereArgs: [account.id],
    );
  }
}
