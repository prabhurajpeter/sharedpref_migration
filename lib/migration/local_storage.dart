import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class LocalStorage {
  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "migration_demo.db");

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute("""
          CREATE TABLE userdata (
            key TEXT PRIMARY KEY,
            value TEXT
          )
        """);
      },
    );
    return _db!;
  }

  Future<void> save(String key, String value) async {
    final db = await database;
    await db.insert("userdata", {
      "key": key,
      "value": value,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<String?> get(String key) async {
    final db = await database;
    final result = await db.query(
      "userdata",
      where: "key = ?",
      whereArgs: [key],
    );
    if (result.isEmpty) return null;
    return result.first["value"] as String?;
  }
}
