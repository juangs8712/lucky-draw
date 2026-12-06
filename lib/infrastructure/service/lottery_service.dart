import 'package:random_numbers/domain/repositories/lottery_repository.dart';
import 'package:random_numbers/domain/use_cases/lottery_available_values.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/lottery_repository_impl.dart';

export 'package:random_numbers/domain/entities/lottery.dart';
export 'package:random_numbers/infrastructure/data/mappers/lottery_mapper.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

class LotteryService with LotteryAvailableValues implements LotteryRepository{
  // -----------------------------------------------------
  @override
  Future<bool> create(Lottery data) {
    return LotteryRepositoryImpl().create(data);
  }
  // -----------------------------------------------------
  @override
  Future<bool> delete(String id) {
    return LotteryRepositoryImpl().delete(id);
  }
  // -----------------------------------------------------
  @override
  Future<List<Lottery>> readAll([ String? filter ]) {
    return LotteryRepositoryImpl().readAll(filter);
  }
  // -----------------------------------------------------
  @override
  Future<Lottery?> readByID(String id) {
    return LotteryRepositoryImpl().readByID(id);
  }
  // -----------------------------------------------------
  @override
  Future<bool> update(Lottery data) {
    return LotteryRepositoryImpl().update(data);
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~