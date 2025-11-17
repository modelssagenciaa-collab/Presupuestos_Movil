import 'package:uuid/uuid.dart';
import '../db/app_database.dart';
import '../models/client.dart';

class ClientRepository {
  final _db = AppDatabase.db;
  final _id = Uuid();
  Future<List<Client>> getAll() async {
    final res = await _db.query('clients');
    return res.map((r) => Client.fromMap(r)).toList();
  }
  Future<void> insert(Client c) async {
    await _db.insert('clients', c.toMap());
  }
  Future<void> delete(String id) async {
    await _db.delete('clients', where: 'id=?', whereArgs: [id]);
  }
  Future<void> update(Client c) async {
    await _db.update('clients', c.toMap(), where: 'id=?', whereArgs: [c.id]);
  }
}
