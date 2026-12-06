import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:uuid/uuid.dart';

import 'package:random_numbers/infrastructure/service/lottery_service.dart';

part 'lottery_settings_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotterySettingsCubit extends Cubit<LotterySettingsState> {
  LotterySettingsCubit() : super(LotterySettingsState());

  // -----------------------------------------------------
  void onChangedId( String id ){
    emit( state.copyWith( id: id ) );
  }
  // -----------------------------------------------------
  void onRestartState(){
    emit(LotterySettingsState());
  }
  // -----------------------------------------------------
  void onChangedName( String name ){
    emit( state.copyWith( name: name ) );
    _validateCanSave();
  }
  // -----------------------------------------------------
  void onChangedMinRange( int minRange ){
    emit( state.copyWith( minRange: minRange ) );
    _validateCanSave();
  }
  // -----------------------------------------------------
  void onChangedMaxRange( int maxRange ){
    emit( state.copyWith( maxRange: maxRange ) );
    _validateCanSave();
  }
  // -----------------------------------------------------
  void onChangedExceptionItem( int item ){
    final exists = state.exception.contains( item );
    final List<int> exceptions = [];
    exceptions.addAll( state.exception );
    if ( exists ) {
      exceptions.remove( item );
    } else {
      exceptions.add( item );
    }
    emit(
      state.copyWith( exception: exceptions ),
    );
  }
  // -----------------------------------------------------
  void onChangedExceptionList( List<int> exceptionList ){
    emit( state.copyWith( exception: exceptionList ) );
  }
  // -----------------------------------------------------
  void onChangedAllowDuplicateWinner( bool allowDuplicateWinner ){
    emit( state.copyWith( allowDuplicateWinner: allowDuplicateWinner ) );
    _validateCanSave();
  }
  // -----------------------------------------------------
  void onChangedWinnerCount( int winnerCount ){
    emit( state.copyWith( winnerCount: winnerCount ) );
    _validateCanSave();
  }
  // -----------------------------------------------------
  void onChangeCanSave( bool canSave){
    emit( state.copyWith( canSave: canSave) );
  }
  // -----------------------------------------------------
  /// Guardar la loteria en la base de datos.
  /// 
  /// Si [isEdit] = true se llama a `LotteryService().update(...)`,
  /// de lo contrario crea una nueva lotería y llama al método interno
  /// `_onCreateLottery()`.
  Future<Lottery> onSaveLottery() async {
    if ( state.isEdit ) {
      // Editar la loteria
      final lottery = _stateToLottery();
      await LotteryService().update( lottery );
      return lottery;
    } else {
      // crear una loteria nueva
      final lottery = await _onCreateLottery();
      return lottery;
    }
  }
  // -----------------------------------------------------
  Future<Lottery> _onCreateLottery() async {

    // Crear el nuevo sorteo
    final lottery = _stateToLottery();

    // Guardar el nuevo sorteo en la BD
    await LotteryService().create(lottery);
    emit(LotterySettingsState());
    return lottery;
  }
  // -----------------------------------------------------
  /// Agrega una nueva lotería al estado para editar la misma.
  void onEditLottery( Lottery lottery ){
    emit(
      LotterySettingsState(
        id                   : lottery.id,
        name                 : lottery.name,
        minRange             : lottery.minRange,
        maxRange             : lottery.maxRange,
        exception            : lottery.exceptions,
        allowDuplicateWinner : lottery.allowDuplicateWinner,
        winnerCount          : lottery.winnerCount,
        winners              : lottery.winners,
        duration             : lottery.duration,
        numCols              : lottery.numCols,
        soundEffect          : lottery.soundEffect,
        music                : lottery.music,
        withdrawal           : lottery.withdrawal,
        restartResult        : lottery.restartResult,
        isEdit               : true, 
      )
    );
  }
  // -----------------------------------------------------
  /// Convierte el [state] actual en un objeto [Lottery].
  /// @return - Un nuevo objeto tipo [Lottery]
  Lottery _stateToLottery(){
    List<int> exceptions = List.from( state.exception );
    exceptions.sort();

     return Lottery(
      id:                   state.id,
      name:                 state.name,
      minRange:             state.minRange,
      maxRange:             state.maxRange,
      winners:              state.winners,
      exceptions:           state.exception,
      allowDuplicateWinner: state.allowDuplicateWinner,
      winnerCount:          state.winnerCount,
      duration:             state.duration,
      numCols:              state.numCols,
      soundEffect:          state.soundEffect,
      music:                state.music,
      withdrawal:           state.withdrawal,
      restartResult:        state.restartResult,
    );
  }
  // -----------------------------------------------------
  /// Valida cuando los datos insertados son válidos y 
  /// pueden ser guardados en la base de datos
  void _validateCanSave(){
    bool canSave = true;
    int maxWinnerValue = state.maxRange - state.minRange + 1;
    if ( maxWinnerValue < 1) maxWinnerValue = 1;

    canSave = 
      state.winnerCount > 0 &&
      state.name.isNotEmpty &&
      state.minRange <= state.maxRange;

    if ( ! state.allowDuplicateWinner ) {
      canSave = canSave &&
        state.winnerCount <= maxWinnerValue;
    }
    
    if ( state.canSave != canSave ) {
      emit(state.copyWith( canSave: canSave ) );
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
