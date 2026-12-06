import 'dart:math';

import 'package:random_numbers/domain/repositories/luckydraw_repository.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/luckydraw/luckydraw_vps_etecsa.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LuckyDrawService implements LuckyDrawRepository{
  static double arcAngle( int arcCount ) => 2 * pi / arcCount;
  // -----------------------------------------------------
  @override
  Future<List<int>> readWinNumbers() async{
    return await LuckyDrawVpsEtecsa().readWinNumbers();
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~