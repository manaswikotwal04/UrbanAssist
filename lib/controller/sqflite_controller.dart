import 'package:flutter/material.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

dynamic database;
void insertAddressData(AddressModel obj) async {
  Database localDB = await database;

  await localDB.insert("Address", obj.tolist(),
      conflictAlgorithm: ConflictAlgorithm.replace);
  print("Inserted");
  getAddressCart();
}

Future<List<Map>> getAddressCart() async {
  Database localDB = await database;
  List<Map<String, dynamic>> getAddressCart = await localDB.query("Address");

  return getAddressCart;
}

Future<void> deleteOrderData(int AddressId) async {
  Database localDB = await database;
  await localDB.delete("Address", where: 'AddressId=?', whereArgs: [AddressId]);
}

Future<void> DBconection() async {
  WidgetsFlutterBinding.ensureInitialized();
  database = openDatabase(join(await getDatabasesPath(), "Address3.db"),
      version: 1, onCreate: (db, version) async {
    await db.execute('''
create table Address(
AddressId INTEGER PRIMARY KEY AUTOINCREMENT,
Name Text,
Mobile Text,
Email Text,
Address Text,
City Text
)
''');
  });
  print("table created");
  getAddressCart();
}

class AddressModel {
  int? AddressId;
  final String Name;
  final String Mobile;
  final String Email;
  final String Address;
  final String City;
  AddressModel(
      {this.AddressId,
      required this.Name,
      required this.Mobile,
      required this.Email,
      required this.Address,
      required this.City});
  Map<String, dynamic> tolist() {
    return {
      'AddressId': AddressId,
      'Name': Name,
      'Mobile': Mobile,
      'Email': Email,
      'Address': Address,
      'City': City
    };
  }

  @override
  String toString() {
    return '{$AddressId,$Name,$Mobile,$Email,$Address,$City}';
  }
}
