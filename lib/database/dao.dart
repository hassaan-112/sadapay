import 'dart:typed_data';

import 'package:sqflite/sqflite.dart';

import 'database.dart';
class Dao {
  Dao._();
  static final Dao dao = Dao._();

  final _db = DBHelper.getInstance;

  // Add image
  Future<bool> addImage(String id, Uint8List image, String title, String description,DateTime date,int isDeleted) async {
    try {
      Database db = await _db.getDB();
      await db.insert('images', {
        'id': id,
        'image': image,
        'title': title,
        'description': description,
        'datetime': date.toIso8601String(),
        'is_deleted': isDeleted,
      });
      return true;
    } catch (e) {
      return false;
    }
  }

  // Get non deleted images
  Future<List<Map<String, dynamic>>> getImages() async {
    try {
      Database db = await _db.getDB();
      return await db.query('images',where: 'is_deleted = 0');
    } catch (e) {
      return [];
    }
  }

  //get all images
  Future<List<Map<String, dynamic>>> getAllImages() async {
    try {
      Database db = await _db.getDB();
      return await db.query('images');
    } catch (e) {
      return [];
    }
  }


  // Delete image by ID
  Future<bool> deleteImage(String id) async {
    try {
      Database db = await _db.getDB();
      await db.update('images', {'is_deleted': 1}, where: 'id = ?', whereArgs: [id]);
      return true;
    } catch (e) {
      return false;
    }
  }

  // Delete all images
  Future<bool> deleteAll() async {
    try {
      Database db = await _db.getDB();
      await db.delete('images');
      return true;
    } catch (e) {
      return false;
    }
  }

}