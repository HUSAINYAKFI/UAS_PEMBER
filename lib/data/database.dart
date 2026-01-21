import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'vegetables.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE vegetables(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            price INTEGER NOT NULL,
            stock INTEGER NOT NULL DEFAULT 0,
            image TEXT,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  // CRUD Operations
  Future<int> insert(Map<String, dynamic> row) async {
    final db = await database;
    return await db.insert('vegetables', row);
  }

  Future<List<Map<String, dynamic>>> queryAll() async {
    final db = await database;
    return await db.query('vegetables', orderBy: 'name');
  }

  Future<int> update(Map<String, dynamic> row) async {
    final db = await database;
    return await db.update(
      'vegetables',
      row,
      where: 'id = ?',
      whereArgs: [row['id']],
    );
  }

  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete(
      'vegetables',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> updateStock(int id, int stock) async {
    final db = await database;
    return await db.rawUpdate(
      'UPDATE vegetables SET stock = ?, updated_at = ? WHERE id = ?',
      [stock, DateTime.now().toIso8601String(), id],
    );
  }

  Future<int> getTotalStock() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(stock) as total FROM vegetables'
    );
    return result.first['total'] as int? ?? 0;
  }
}