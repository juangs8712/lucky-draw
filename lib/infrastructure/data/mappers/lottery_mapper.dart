import 'dart:convert';

import 'package:random_numbers/domain/entities/lottery.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryMapper {
  // -----------------------------------------------------
  static Map<String, dynamic> toMap( Lottery data ) {
    return {
      'id'                   : data.id,
      'name'                 : data.name,
      'minRange'             : data.minRange,
      'maxRange'             : data.maxRange,
      'winners'              : json.encode( data.winners ),
      'exceptions'           : json.encode( data.exceptions ),
      'allowDuplicateWinner' : data.allowDuplicateWinner ? 1 : 0,
      'winnerCount'          : data.winnerCount,
      'duration'             : data.duration,
      'numCols'              : data.numCols,
      'soundEffect'          : data.soundEffect   ? 1 : 0,
      'music'                : data.music        ? 1 : 0,
      'withdrawal'           : data.withdrawal    ? 1 : 0,
      'restartResult'        : data.restartResult ? 1 : 0,
    };
  }
  // -----------------------------------------------------
  static Lottery fromMap(Map<String, dynamic> map) {
    final allowDuplicate = map['allowDuplicateWinner'] == 1 ? 'true' : 'false';
    final soundEffect    = map['soundEffect'] == 1 ? 'true' : 'false';
    final music          = map['music'] == 1 ? 'true' : 'false';
    final withdrawal     = map['withdrawal'] == 1 ? 'true' : 'false';
    final restartResult  = map['restartResult'] == 1 ? 'true' : 'false';
    
    return Lottery(
      id                   : map['id'] ?? '',
      name                 : map['name'] ?? '',
      minRange             : map['minRange']?.toInt() ?? 0,
      maxRange             : map['maxRange']?.toInt() ?? 0,
      winners              : List<int>.from( json.decode( map['winners'] ) ),
      exceptions           : List<int>.from( json.decode( map['exceptions'] ) ),
      winnerCount          : map['winnerCount']?.toInt() ?? 0,
      duration             : map['duration']?.toInt() ?? 2,
      numCols              : map['numCols']?.toInt() ?? 4,
      allowDuplicateWinner : bool.parse( allowDuplicate ),
      soundEffect          : bool.parse( soundEffect ),
      music                : bool.parse( music ),
      withdrawal           : bool.parse( withdrawal ),
      restartResult        : bool.parse( restartResult ),
    );
  }
  // -----------------------------------------------------
  static String toJson( Lottery data ) => json.encode(toMap( data ));
  // -----------------------------------------------------
  static Lottery fromJson(String source) => fromMap(json.decode(source));
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~