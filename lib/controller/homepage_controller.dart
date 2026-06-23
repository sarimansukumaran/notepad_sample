import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';

class HomepageController with ChangeNotifier {
  static late Database database;

  List<Map<String, dynamic>> listofnotes = [];

  static Future initdb() async {
    database = await openDatabase(
      'notepad.db',
      version: 1,
      onCreate: (Database db, int version) async {
        // When creating the db, create the table
        await db.execute(
          'CREATE TABLE Notepad (id INTEGER PRIMARY KEY, title TEXT, note TEXT)',
        );
      },
    );
  }

  Future addData(String title, String note) async {
    await database.rawInsert('INSERT INTO Notepad(title, note) VALUES(?, ?)', [
      title,
      note,
    ]);

    await getdata();
    notifyListeners();
  }

  Future getdata() async {
    listofnotes = await database.rawQuery('SELECT * FROM Notepad');
    print(listofnotes);
    notifyListeners();
  }

  Future updateData(String title, String note, num id) async {
    await database.rawUpdate(
      'UPDATE Notepad SET title = ?, note = ? WHERE id = ?',
      [title, note, id],
    );
    await getdata();
    notifyListeners();
  }

  Future deleteData(int id) async {
    print("Deleting id: $id");
    await database.rawDelete('DELETE FROM Notepad WHERE id = ?', [id]);
    await getdata();
    notifyListeners();
  }
}
