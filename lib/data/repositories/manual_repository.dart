import 'package:uuid/uuid.dart';
import '../db/app_database.dart';
import '../models/manual.dart';

class ManualRepository {
  final _db = AppDatabase.db;
  final _id = Uuid();
  Future<List<Manual>> getAll() async {
    final res = await _db.query('manuals');
    return res.map((r) => Manual.fromMap(r)).toList();
  }
  Future<void> insert(String name) async {
    final m = Manual(id: _id.v4(), name: name);
    await _db.insert('manuals', m.toMap());
  }
  Future<void> delete(String id) async {
    await _db.delete('manuals', where: 'id=?', whereArgs: [id]);
  }
  Future<void> update(Manual m) async {
    await _db.update('manuals', m.toMap(), where: 'id=?', whereArgs: [m.id]);
  }
}
