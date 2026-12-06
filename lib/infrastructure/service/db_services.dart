import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:random_numbers/infrastructure/data/sql/db_schema.dart';
import 'package:sqflite/sqflite.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class DBService{
  static Database? _database;
  static final DBService db = DBService._internal();

  DBService._internal();
  // -----------------------------------------------------
  /// devuelve un objeto de tipo Database
  static Future<Database?> get database async {
    if( _database != null ) return _database;

    _database = await initDB();

    return _database;
  }
  // -----------------------------------------------------
  static void dispose() => _database?.close();
  // -----------------------------------------------------
  /// Función para inicializar la base de datos.
  /// 
  /// Inicializa la BD y devuelve una conexión a la misma,
  /// además de crear la base de datos cuando esta no existe.
  static Future<Database?> initDB() async {
    Directory documentDirectory = await getApplicationDocumentsDirectory();

    final path = join( documentDirectory.path, 'lottery.db' );
  
    return await openDatabase( 
      path,
      version: 1,
      onOpen: (db) {},
      onCreate: (Database db, int version) async {
          await _executeSqlList(db, dbSquema );
      }, 
      onUpgrade: (db, oldVersion, newVersion) async {
        if ( oldVersion < newVersion ) {
          // await _executeSqlList(db, sqlOnUpdateDB );
        }
      },
    );
  }
  // -----------------------------------------------------
  static Future<void> _executeSqlList(Database db, String sqlString) async {
    final sqlList = sqlString.split( ';' );

    for (var sql in sqlList) {
      if ( sql.length > 5 ) {
        await db.execute( '$sql;' );        
      }
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

