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
}
