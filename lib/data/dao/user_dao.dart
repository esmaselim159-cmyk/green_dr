import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import '../database/database_helper.dart';
import '../models/plant_model.dart';

class UserDao {
  final DatabaseHelper _dbHelper = DatabaseHelper();

  static const String tablePlants = 'plants';
  static const String tableUsers = 'users';

  // Displays the structure of the users table for debugging purposes
  Future<void> debugTableSchema() async {
    final db = await _dbHelper.database;
    var tableInfo = await db.rawQuery("PRAGMA table_info($tableUsers)");
    debugPrint("🏗️ [DEBUG] Table columns: $tableInfo");
  }

  // Inserts a new user record after sanitizing input values
  Future<int> createUser(Map<String, dynamic> user) async {
    final db = await _dbHelper.database;
    final Map<String, dynamic> cleanUser = {
      'username': user['username']?.toString().trim(),
      'email': user['email']?.toString().trim(),
      'password': user['password'].toString().trim(),
    };
    return await db.insert(
      tableUsers,
      cleanUser,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Retrieves a user using either email or username with password validation
  Future<Map<String, dynamic>?> getUser(String identifier, String password) async {
    final db = await _dbHelper.database;
    final cleanId = identifier.trim();
    final cleanPassword = password.trim();

    debugPrint("🔍 Searching user: $cleanId");

    List<Map<String, dynamic>> results = await db.query(
      tableUsers,
      where: '(email = ? OR username = ?) AND password = ?',
      whereArgs: [cleanId, cleanId, cleanPassword],
    );

    if (results.isNotEmpty) {
      debugPrint("✅ User found!");
      return results.first;
    } else {
      debugPrint("❌ No user found");
      return null;
    }
  }

  // Verifies current credentials before updating the password
  Future<bool> updatePassword(
      String email,
      String currentPassword,
      String newPassword,
      ) async {
    final db = await _dbHelper.database;

    // Validates that the current password matches the stored record
    final List<Map<String, dynamic>> existingUser = await db.query(
      tableUsers,
      where: 'email = ? AND password = ?',
      whereArgs: [email.trim(), currentPassword.trim()],
    );

    if (existingUser.isEmpty) {
      debugPrint("❌ [DAO]: Current password mismatch for $email");
      return false;
    }

    // Updates the password field for the selected user
    int count = await db.update(
      tableUsers,
      {'password': newPassword.trim()},
      where: 'email = ?',
      whereArgs: [email.trim()],
    );

    debugPrint("🔄 [DAO]: Password updated successfully for $email");
    return count > 0;
  }

  // ===================== PLANTS =====================

  // Inserts a plant entity into the plants table
  Future<int> insertPlant(PlantModel plant) async {
    final db = await _dbHelper.database;
    return await db.insert(
      tablePlants,
      plant.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Retrieves all plant records and maps them to PlantModel objects
  Future<List<PlantModel>> getAllPlants() async {
    final db = await _dbHelper.database;
    final List<Map<String, dynamic>> maps = await db.query(tablePlants);
    return List.generate(maps.length, (i) => PlantModel.fromMap(maps[i]));
  }

  // Updates an existing plant record using its primary key
  Future<int> updatePlant(PlantModel plant) async {
    final db = await _dbHelper.database;
    return await db.update(
      tablePlants,
      plant.toMap(),
      where: 'id = ?',
      whereArgs: [plant.id],
    );
  }

  // Removes a plant record from the database by its identifier
  Future<int> deletePlant(int id) async {
    final db = await _dbHelper.database;
    return await db.delete(
      tablePlants,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}