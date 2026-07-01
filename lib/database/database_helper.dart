import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('rosca.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    // Members Table
    await db.execute('''
      CREATE TABLE members(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT,
        address TEXT,
        totalAccounts INTEGER
      )
    ''');

    // Accounts Table
    await db.execute('''
      CREATE TABLE accounts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        memberId INTEGER,
        accountNumber INTEGER,
        startDate TEXT,
        status TEXT
      )
    ''');

    await db.execute('''
CREATE TABLE payments(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  accountId INTEGER,
  weekNumber INTEGER,
  status TEXT,
  fine REAL,
  paidDate TEXT,
  remarks TEXT
)
''');

    await db.execute('''
CREATE TABLE loans(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  accountId INTEGER,
  amount REAL,
  interest REAL,
  paidAmount REAL,
  startDate TEXT,
  isActive INTEGER
)
''');

    await db.execute('''
CREATE TABLE loan_payments(
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  loanId INTEGER,
  amount REAL,
  paymentDate TEXT
)
''');
  }
}
