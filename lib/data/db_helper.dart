import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import '../models/workout.dart';

class DbHelper {
  DbHelper._privateConstructor();
  static final DbHelper instance = DbHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    final dbDir = await databaseFactory.getDatabasesPath();
    final dbPath = p.join(dbDir, 'fitmate.db');

    return await databaseFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(version: 1, onCreate: _onCreate),
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE workouts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        isFavorite INTEGER NOT NULL DEFAULT 0
      );
    ''');
  }

  Future<int> insertWorkout(Workout workout) async {
    final db = await database;
    return db.insert('workouts', workout.toMap());
  }

  Future<List<Workout>> getWorkouts() async {
    final db = await database;
    final maps = await db.query('workouts', orderBy: 'id DESC');
    return maps.map((m) => Workout.fromMap(m)).toList();
  }

  Future<int> updateWorkout(Workout workout) async {
    final db = await database;
    return db.update(
      'workouts',
      workout.toMap(),
      where: 'id = ?',
      whereArgs: [workout.id],
    );
  }

  Future<int> deleteWorkout(int id) async {
    final db = await database;
    return db.delete('workouts', where: 'id = ?', whereArgs: [id]);
  }
}
