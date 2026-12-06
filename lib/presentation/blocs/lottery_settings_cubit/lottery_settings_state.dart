
part of 'lottery_settings_cubit.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@immutable
class LotterySettingsState {
  // Atributos de [Lottery] utilizados en el bloc
  final String id;
  final String name;
  final int minRange;
  final int maxRange;
  final List<int> exception;
  final bool allowDuplicateWinner;
  final int winnerCount;

  // Atributos de [Lottery] que no se utilizan en el Bloc
  // estos se definen para mantener el estado del lottery mientras se esta editando
  final List<int> winners;
  final int duration;
  final int numCols;
  final bool soundEffect;
  final bool music;
  final bool withdrawal;
  final bool restartResult;

  // estos son atributos internos del bloc
  final bool canSave;
  final bool isEdit;
  final List<int> randomNumbers; 

  // -----------------------------------------------------
  LotterySettingsState({
    String? id,
    this.name = 'Nuevo sorteo disponible',
    this.minRange = 1,
    this.maxRange = 100,
    this.exception = const [],
    this.allowDuplicateWinner = false,
    this.winnerCount = 10,
    this.winners = const [],
    this.duration = 2,
    this.numCols = 4,
    this.soundEffect = true,
    this.music = true,
    this.withdrawal = true,
    this.restartResult = true,

    this.canSave = true,
    this.isEdit = false,
    this.randomNumbers = const [],
  }) : id = id ?? const Uuid().v4();
  // -----------------------------------------------------

  LotterySettingsState copyWith({
    String? id,
    String? name,
    int? minRange,
    int? maxRange,
    List<int>? exception,
    bool? allowDuplicateWinner,
    int? winnerCount,

    List<int>? winners,
    int? duration,
    int? numCols,
    bool? soundEffect,
    bool? music,
    bool? withdrawal,
    bool? restartResult,

    bool? canSave,
    bool? isEdit,
    List<int>? randomNumbers,
  }) => LotterySettingsState(
      id                   : id                   ?? this.id,
      name                 : name                 ?? this.name,
      minRange             : minRange             ?? this.minRange,
      maxRange             : maxRange             ?? this.maxRange,
      exception            : exception            ?? this.exception,
      allowDuplicateWinner : allowDuplicateWinner ?? this.allowDuplicateWinner,
      winnerCount          : winnerCount          ?? this.winnerCount,
      canSave              : canSave              ?? this.canSave,
      isEdit               : isEdit               ?? this.isEdit,
      randomNumbers        : randomNumbers        ?? this.randomNumbers,

      winners              : winners              ?? this.winners,
      duration             : duration             ?? this.duration,
      numCols              : numCols              ?? this.numCols,
      soundEffect          : soundEffect          ?? this.soundEffect,
      music                : music                ?? this.music,
      withdrawal           : withdrawal           ?? this.withdrawal,
      restartResult        : restartResult        ?? this.restartResult,
    );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

