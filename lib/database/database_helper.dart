import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/note.dart';

class DatabaseHelper {
  static Database? _database;

static const String tableName = "notes";

Future<Database> get database async {

  if (_database != null) {
    return _database!;
  }

  _database = await _initDatabase();

  return _database!;
}

Future<Database> _initDatabase() async {

  String path = join(
    await getDatabasesPath(),
    "notes.db",
  );

  return await openDatabase(
    path,
    version: 1,
    onCreate: _onCreate,
  );
}

Future<void> _onCreate(Database db, int version) async {

  await db.execute('''
    CREATE TABLE notes(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      titre TEXT,
      description TEXT
    )
  ''');
}

Future<int> insertNote(Note note) async {

  final db = await database;

  return await db.insert(
    tableName,
    note.toMap(),
  );
}

Future<List<Note>> getNotes() async {

  final db = await database;

  final List<Map<String, dynamic>> maps =
      await db.query(tableName);

  return List.generate(
    maps.length,
    (index) => Note.fromMap(maps[index]),
  );
}

Future<int> updateNote(Note note) async {

  final db = await database;

  return await db.update(
    tableName,
    note.toMap(),
    where: 'id = ?',
    whereArgs: [note.id],
  );
}

Future<int> deleteNote(int id) async {

  final db = await database;

  return await db.delete(
    tableName,
    where: 'id = ?',
    whereArgs: [id],
  );
}



}