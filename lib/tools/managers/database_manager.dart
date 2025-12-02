//import 'package:get_storage/get_storage.dart';
/*import 'dart:io' as io;
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart'; // path_provider: ^2.0.15
import 'package:path_provider/path_provider.dart'; //path_provider: ^2.0.15
import 'package:sqflite/sqflite.dart'; // sqflite: ^2.2.4

/*
Step 1. set in pubspec.yaml
  path_provider: ^2.0.15
  sqflite: ^2.2.4

Step 2.
* */

class DatabaseManager {
  static const dataBaseName = "eCommandControl.db";
  static const dataBaseFolder = "appdata";
  static const dataBaseVersion = 1;
  String rawUniqueID = 'raw_id';
  static Database? databaseObject;

  DatabaseManager.privateConstructor();

  static final DatabaseManager instance = DatabaseManager.privateConstructor();

  DatabaseManager() {
    getDatabaseObject(dataBaseName);
    projectTables();
  }

  Future<Database?> getDatabaseObject(String databaseName) async
  {
    if (databaseObject != null) return databaseObject;
    databaseObject = await initDatabase(dataBaseName);
    return databaseObject;
  }

  initDatabase(String databaseName) async
  {
    Directory docDir = await getApplicationDocumentsDirectory();
    String path = join(docDir.path, databaseName);
    if (kDebugMode) {
      print('DatabasePath: $path');
    }
    return await openDatabase(path, version: dataBaseVersion);
  }

  Future createTable(String tableName, List<String> tableColumns) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);

    String columnSetup = '$rawUniqueID INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, ';
    for (int i = 0; i < tableColumns.length; i++) {
      columnSetup = '$columnSetup${tableColumns[i]}';
      if (tableColumns[i].toString().contains('_int')) {
        columnSetup = '$columnSetup INT NULL';
      } else if (tableColumns[i].toString().contains('_date')) {
        columnSetup = '$columnSetup TEXT NULL';
      }
      else if (tableColumns[i].toString().contains('_blob')) {
        columnSetup = '$columnSetup BLOB NULL';
      }
      else {
        columnSetup = '$columnSetup TEXT NULL';
      }

      if (i + 1 != tableColumns.length) {
        columnSetup = '$columnSetup, ';
      }
    }
    String createTableQuery = 'CREATE TABLE $tableName ($columnSetup)';
    try {
      await db?.execute(
          '''
      $createTableQuery
      '''
      );
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  // function to insert , query, update and delete
  Future<int?> insertOneRowInTable(Map<String, dynamic> row,
      String tableName) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);
    try {
      await db?.insert(tableName, row);
      return 1;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return 0;
    }
  }

// Query all rows
  Future<List<Map<String, dynamic>>?> fetchAllTableData(String tableName) async
  {
    String query = 'SELECT * FROM $tableName';
    Database? db = await instance.getDatabaseObject(dataBaseName);
    try {
      List<Map<String, Object?>>? output = await db?.rawQuery(query);
      return output;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      List<Map<String, Object?>> res = [];
      return res;
    }
  }

  // Query Specific
  Future<List<Map<String, dynamic>>?> fetchSelectedDataFromTable(
      String sqlQuery) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);
    ////// inbuilt function to get specific query/////
    //var res = await db?.query(tableName, where: "age > ?", whereArgs: [age]);

    //// raw query to get specific query
    // eg: 'SELECT * FROM $tableName WHERE age >?'
    try {
      List<Map<String, Object?>>? output = await db?.rawQuery(sqlQuery);
      return output;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      List<Map<String, Object?>> res = [];
      return res;
    }
  }

//// delete row with where clause
  Future<int?> deleteData(String deleteQuery) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);
    ////// inbuilt function to get specific query/////
    //var res = await db?.delete(tableName, where: "id = ?", whereArgs: [id]);
    //// raw query to get specific query
    // eg: 'DELETE FROM my_table WHERE id =?'
    if (kDebugMode) {
      print(deleteQuery);
    }
    try {
      var res = await db?.rawDelete(deleteQuery);
      return res;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return -1;
    }
  }

  //// update with where clause
  Future<int?> updateData(Map<String, dynamic> row, String tableName,
      int columnId) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);
    ////// inbuilt function to get specific query/////
    //var res = await db?.update(tableName, { "name": "mithun", "age": 32},where: "id = ?", whereArgs: [id]);

    String updateQuery = "update $tableName set ";
    List updateColumn = row.keys.toList();
    for (int i = 0; i < updateColumn.length; i++) {
      updateQuery = '$updateQuery${updateColumn[i]} ';
      updateQuery = '$updateQuery = ';
      var value = row[updateColumn[i]];
      updateQuery = "$updateQuery'$value'";
      if (i + 1 != updateColumn.length) {
        updateQuery = '$updateQuery, ';
      }
    }
    String updateTableQuery = "$updateQuery where $rawUniqueID = $columnId";

    //// raw query to get specific query
    // eg: 'UPDATE my_table SET name = ?, age = ? WHERE id =?'
    try {
      var res = await db?.rawUpdate(updateTableQuery);
      return res;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return -1;
    }
  }

  //// update with where clause
  Future<int?> updateDataByCondition(Map<String, dynamic> dataMap,
      String tableName, String condition) async
  {
    Database? db = await instance.getDatabaseObject(dataBaseName);
    ////// inbuilt function to get specific query/////
    //var res = await db?.update(tableName, { "name": "mithun", "age": 32},where: "id = ?", whereArgs: [id]);

    String updateQuery = "update $tableName set ";
    List updateColumn = dataMap.keys.toList();
    for (int i = 0; i < updateColumn.length; i++) {
      updateQuery = '$updateQuery${updateColumn[i]} ';
      updateQuery = '$updateQuery = ';
      var value = dataMap[updateColumn[i]];
      updateQuery = "$updateQuery'$value'";
      if (i + 1 != updateColumn.length) {
        updateQuery = '$updateQuery, ';
      }
    }
    String updateTableQuery = "$updateQuery where $condition";

    //// raw query to get specific query
    // eg: 'UPDATE my_table SET name = ?, age = ? WHERE id =?'
    try {
      var res = await db?.rawUpdate(updateTableQuery);
      return res;
    }
    catch (e) {
      if (kDebugMode) {
        print(e);
      }
      return 0;
    }
  }

  ////////////////////////////
  ////////////////////////////
  /// Project Related ////////
  ////////////////////////////
  ////////////////////////////

  /// Tables

  String tableNotes = "Notes";

  /// Columns /// AttachmentList
  String columnTableNotesTitle = 'title';
  String columnTableFileIncidentId = 'description';
  String columnTableFileType = 'date';


  void projectTables() async
  {
    await createTable(tableNotes, [
      columnTableNotesTitle,
      columnTableFileIncidentId,
      columnTableFileType
    ]);
  }

  /// Project Operations

  String fetchAllNotesQuery = "SELECT * FROM ";
  //static String fetchAttachmentsQuery = "SELECT * FROM $tableAttachmentList WHERE $columnAttachmentTableFileIncidentId = ";

  //static String updateIncidentByIncidentId = " $columnIncidentTableIncidentId = ";

  //static String updateAttachmentListByIncidentId = " $columnAttachmentTableFileIncidentId = ";

   String deleteSingleNotesQuery = "DELETE FROM 'Notes' WHERE raw_id = ";

}*/

///Database with GetX ////
/*class DatabaseWithGet extends GetStorage
{
  final String dbKey = "dbKeyEAuthentication";
  final dataBox = GetStorage();
  init() async {
    await GetStorage.init();
  }


  void writeDataInDB(){
    dataBox.write(dbKey, 'GetX is the best');
  }
  }
 */
