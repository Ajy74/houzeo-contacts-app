import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../model/contact_model.dart';
import '../utils/constants.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  // Get DB instance
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('contacts.db');
    return _database!;
  }

  // Initialize DB
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  // Create Table
  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contacts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        phone TEXT NOT NULL,
        email TEXT,
        isFavorite INTEGER NOT NULL
      )
    ''');
  }

  // Insert Contact
  Future<int> insertContact(Contact contact) async {
    try {
      final db = await instance.database;
      return await db.insert(
        AppConstant.CONTACT_TABLE,
        contact.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (e) {
      throw Exception("Insert failed: $e");
    }
  }

  // Get All Contacts
  Future<List<Contact>> getAllContacts() async {
    final db = await instance.database;
    final result = await db.query(AppConstant.CONTACT_TABLE, orderBy: 'name ASC');

    return result.map((json) => Contact.fromMap(json)).toList();
  }

  // Get All Contacts
  Future<Contact> getContactById(int id) async {
    final db = await instance.database;
    final result = await db.query(
      AppConstant.CONTACT_TABLE,
      where: 'id = ?',
      whereArgs: [id],
    );

    if (result.isNotEmpty) {
      return Contact.fromMap(result.first);
    } else {
      throw Exception("Contact not found");
    }
  }

  // Get Favorite Contacts
  Future<List<Contact>> getFavoriteContacts() async {
    final db = await instance.database;

    final result = await db.query(
      AppConstant.CONTACT_TABLE,
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: 'name ASC'
    );

    return result.map((json) => Contact.fromMap(json)).toList();
  }

  // Update Contact
  Future<int> updateContact(Contact contact) async {
    try {
      final db = await instance.database;

      return await db.update(
        AppConstant.CONTACT_TABLE,
        contact.toMap(),
        where: 'id = ?',
        whereArgs: [contact.id],
      );
    } catch (e) {
      throw Exception("Update failed: $e");
    }
  }

  // Delete Contact
  Future<int> deleteContact(int id) async {
    try{
      final db = await instance.database;

      return await db.delete(
        AppConstant.CONTACT_TABLE,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception("Delete failed: $e");
    }
  }


}
