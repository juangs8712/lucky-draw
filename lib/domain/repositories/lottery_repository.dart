import 'package:random_numbers/domain/entities/lottery.dart';

export 'package:random_numbers/domain/entities/lottery.dart';
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
abstract class LotteryRepository{
  Future<bool> create( Lottery data );
  Future<bool> delete( String id );
  Future<List<Lottery>> readAll([ String? filter ]);
  Future<Lottery?> readByID( String id );
  Future<bool> update( Lottery data );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~