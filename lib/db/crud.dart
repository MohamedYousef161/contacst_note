import 'package:contacst_note/contacts.dart';
import 'package:contacst_note/db/db_helper.dart';

class Crud {
  Crud._();

  static Future<void> insertContact(Contacst contact) async {
    final db = await DbHelper.database();

    await db.insert(
      "contacts",
      contact.toMap(),
    );
  }

  static Future<List<Contacst>> getContacts() async {
    final db = await DbHelper.database();

    final List<Map<String, dynamic>> data =
    await db.query("contacts");

    return data.map((e) => Contacst.fromMap(e)).toList();
  }

  static Future<void> deleteContact(int id) async {
    final db = await DbHelper.database();

    await db.delete(
      "contacts",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}