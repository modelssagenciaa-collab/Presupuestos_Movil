import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:async';
import '../models/manual.dart';
import '../models/product.dart';
import '../models/client.dart';
import '../models/template.dart';
import '../models/budget.dart';
import '../models/budget_item.dart';

class AppDatabase {
  static Database? _db;
  static Future<void> init() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'app_database.db');
    _db = await openDatabase(path, version: 1, onCreate: (db, v) async {
      await db.execute('''
        CREATE TABLE manuals (id TEXT PRIMARY KEY, name TEXT)
      ''');
      await db.execute('''
        CREATE TABLE products (id TEXT PRIMARY KEY, manual_id TEXT, name TEXT, unit_price REAL, unit_type TEXT)
      ''');
      await db.execute('''
        CREATE TABLE clients (id TEXT PRIMARY KEY, name TEXT, company TEXT, phone TEXT, email TEXT, address TEXT, city TEXT, document TEXT, notes TEXT)
      ''');
      await db.execute('''
        CREATE TABLE template (id TEXT PRIMARY KEY, title TEXT, header_text TEXT, footer_text TEXT, logo_path TEXT, primary_color TEXT, secondary_color TEXT)
      ''');
      await db.execute('''
        CREATE TABLE budgets (id TEXT PRIMARY KEY, manual_id TEXT, client_id TEXT, note TEXT, created_at TEXT)
      ''');
      await db.execute('''
        CREATE TABLE budget_items (id TEXT PRIMARY KEY, budget_id TEXT, product_id TEXT, quantity REAL, total_price REAL)
      ''');
    });
  }

  static Database get db {
    if (_db == null) throw Exception('Database not initialized. Call AppDatabase.init() first.');
    return _db!;
  }
}
