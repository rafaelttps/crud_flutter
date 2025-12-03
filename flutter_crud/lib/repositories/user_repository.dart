import '../database/db.dart';
import '../models/user.dart';

class UserRepository {
  final db = AppDatabase();

  Future<int> createUser(User user) async {
    final database = await db.database;
    return await database.insert('users', user.toMap());
  }

  Future<List<User>> getUsers() async {
    final database = await db.database;
    final result = await database.query('users');
    return result.map((map) => User.fromMap(map)).toList();
  }

  Future<int> updateUser(User user) async {
    final database = await db.database;
    return await database.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> deleteUser(int id) async {
    final database = await db.database;
    return await database.delete(
      'users',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
