
import 'package:flutter/foundation.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class Lottery {
  final String id;
  final String name;
  final int minRange;
  final int maxRange;
  final List<int> winners;
  final List<int> exceptions;
  final bool allowDuplicateWinner;
  final int winnerCount;

  /// 0 - Manualmente; 1 - Ahora; 2 - dos segundos; 4 - cuatro segundos
  final int duration;
  final int numCols;
  final bool soundEffect;
  final bool music;
  final bool withdrawal;
  final bool restartResult;

  // -----------------------------------------------------
  Lottery({
    required this.id,
    required this.name,
    required this.minRange,
    required this.maxRange,
    required this.winners,
    required this.exceptions,
    required this.allowDuplicateWinner,
    required this.winnerCount,
    this.duration = 2,
    this.numCols = 4,
    this.soundEffect = true,
    this.music = true,
    this.withdrawal = true,
    this.restartResult = true,
  });

  // -----------------------------------------------------
  Lottery copyWith({
    String? id,
    String? name,
    int? minRange,
    int? maxRange,
    List<int>? winners,
    List<int>? exceptions,
    bool? allowDuplicateWinner,
    int? winnerCount,
    int? duration,
    int? numCols,
    bool? soundEffect,
    bool? music,
    bool? withdrawal,
    bool? restartResult,
  }) => Lottery(
      id                   : id                   ?? this.id,
      name                 : name                 ?? this.name,
      minRange             : minRange             ?? this.minRange,
      maxRange             : maxRange             ?? this.maxRange,
      winners              : winners              ?? this.winners,
      exceptions           : exceptions           ?? this.exceptions,
      allowDuplicateWinner : allowDuplicateWinner ?? this.allowDuplicateWinner,
      winnerCount          : winnerCount          ?? this.winnerCount,
      duration             : duration             ?? this.duration,
      numCols              : numCols              ?? this.numCols,
      soundEffect          : soundEffect          ?? this.soundEffect,
      music                : music                ?? this.music,
      withdrawal           : withdrawal           ?? this.withdrawal,
      restartResult        : restartResult        ?? this.restartResult,
    );
  // -----------------------------------------------------

  @override
  String toString() {
    return 'Lottery(id: $id, name: $name, minRange: $minRange, maxRange: $maxRange, winners: $winners, exceptions: $exceptions, allowDuplicateWinner: $allowDuplicateWinner, winnerCount: $winnerCount, duration: $duration, numCols: $numCols, soundEffect: $soundEffect, music: $music, withdrawal: $withdrawal, restartResult: $restartResult)';
  }

  // -----------------------------------------------------
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is Lottery &&
      other.id == id &&
      other.name == name &&
      other.minRange == minRange &&
      other.maxRange == maxRange &&
      listEquals(other.winners, winners) &&
      listEquals(other.exceptions, exceptions) &&
      other.allowDuplicateWinner == allowDuplicateWinner &&
      other.winnerCount == winnerCount &&
      other.duration == duration &&
      other.numCols == numCols &&
      other.soundEffect == soundEffect &&
      other.music == music &&
      other.withdrawal == withdrawal &&
      other.restartResult == restartResult;
  }
  // -----------------------------------------------------
  @override
  int get hashCode {
    return id.hashCode ^
      name.hashCode ^
      minRange.hashCode ^
      maxRange.hashCode ^
      winners.hashCode ^
      exceptions.hashCode ^
      allowDuplicateWinner.hashCode ^
      winnerCount.hashCode ^
      duration.hashCode ^
      numCols.hashCode ^
      soundEffect.hashCode ^
      music.hashCode ^
      withdrawal.hashCode ^
      restartResult.hashCode;
  }
  // -----------------------------------------------------
}
//  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
