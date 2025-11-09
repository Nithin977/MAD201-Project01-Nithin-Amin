/// F2025 MAD201-01 Cross Platform Mobile Apps (Flutter)
/// Project 1 – Smart Budget Tracker Lite
/// Student: Nithin Amin (A00194432)
///
/// SQLite helper for CRUD operations on transactions.
/// Supports Android/iOS (sqflite) and Windows/macOS/Linux (sqflite_common_ffi).

import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../models/transaction_model.dart';

class DBHelper {
  DBHelper._internal();
  static final DBHelper instance = DBHelper._internal();

  static const _dbName = 'budget.db';
  static const _dbVersion = 1;
  static const table = 'transactions';

  Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    // ✅ Initialize FFI when running on Windows, macOS, or Linux
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);

    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $table(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT,
            amount REAL,
            type TEXT,
            category TEXT,
            date TEXT
          )
        ''');
      },
    );
  }

  Future<int> insert(BudgetTransaction tx) async {
    final db = await database;
    return await db.insert(
      table,
      tx.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> update(BudgetTransaction tx) async {
    final db = await database;
    return await db.update(
      table,
      tx.toMap(),
      where: 'id = ?',
      whereArgs: [tx.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<List<BudgetTransaction>> getAll() async {
    final db = await database;
    final maps = await db.query(table, orderBy: 'date DESC');
    return maps.map((m) => BudgetTransaction.fromMap(m)).toList();
  }

  /// Returns total for "Income" or "Expense"
  Future<double> getTotalByType(String type) async {
    final db = await database;
    final res = await db.rawQuery(
      'SELECT SUM(amount) as total FROM $table WHERE type = ?',
      [type],
    );
    final total = res.first['total'] as num?;
    return (total ?? 0).toDouble();
  }

  /// Returns totals grouped by category as Map<category, total>
  Future<Map<String, double>> getTotalsByCategory(String type) async {
    final db = await database;
    final res = await db.rawQuery(
      '''
      SELECT category, SUM(amount) as total
      FROM $table
      WHERE type = ?
      GROUP BY category
      ORDER BY total DESC
    ''',
      [type],
    );
    final map = <String, double>{};
    for (final row in res) {
      map[row['category'] as String] = (row['total'] as num).toDouble();
    }
    return map;
  }

  /// Returns totals grouped by YYYY-MM
  Future<Map<String, double>> getMonthlyTotals(String type) async {
    final db = await database;
    final res = await db.rawQuery(
      '''
      SELECT substr(date, 1, 7) as ym, SUM(amount) as total
      FROM $table
      WHERE type = ?
      GROUP BY ym
      ORDER BY ym DESC
    ''',
      [type],
    );
    final map = <String, double>{};
    for (final row in res) {
      map[row['ym'] as String] = (row['total'] as num).toDouble();
    }
    return map;
  }
}
