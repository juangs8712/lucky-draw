
import 'package:random_numbers/domain/repositories/lottery_repository.dart';
import 'package:random_numbers/infrastructure/data/mappers/lottery_mapper.dart';
import 'package:random_numbers/infrastructure/service/db_services.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryRepositoryImpl implements LotteryRepository{
  // -----------------------------------------------------
  @override
  Future<bool> create(Lottery data) async {
    final db = await DBService.database;
    // print( LotteryMapper.toMap(data ));
    final records = await db?.insert( 
      'lottery', 
      LotteryMapper.toMap( data )
    );

    return (records ?? 0) > 0;
  }
  // -----------------------------------------------------
  @override
  Future<bool> delete(String id) async{
    final db = (await DBService.database)!;
    final resp = await db.delete(
      'lottery',
      where: 'id = ?',
      whereArgs: [ id ],
    );
    
    return resp > 0;
  }
  // -----------------------------------------------------
  @override
  Future<List<Lottery>> readAll([ String? filter ]) async{
    final db = (await DBService.database)!;
    String query = 'SELECT * FROM lottery';
    List<Map<String, Object?>> resp;

    if ( filter != null && filter.isNotEmpty ) {
      query += ' WHERE name LIKE ?';
      resp = await db.rawQuery( query, ['%$filter%'] );
    }else{
      resp = await db.rawQuery( query );
    }

    final items = resp.map((map) =>
      LotteryMapper.fromMap(map) 
    ).toList();

    return items;
  }
  // -----------------------------------------------------
  @override
  Future<Lottery?> readByID(String id) async{
    final db = (await DBService.database)!;

    final resp = await db.query(
      'SELECT * FROM lottery',
      where: 'id = ?',
      whereArgs: [ id ],
    );

    if ( resp.isEmpty ) return null;
    
    final lottery = LotteryMapper.fromMap(resp[0]);
    return lottery;
  }
  // -----------------------------------------------------
  @override
  Future<bool> update(Lottery data) async{
    final db = (await DBService.database)!;

    final resp = await db.update(
      'lottery', 
      LotteryMapper.toMap(data),
      where: 'id = ?',
      whereArgs: [ data.id ],
    );
    
    return resp > 0;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~