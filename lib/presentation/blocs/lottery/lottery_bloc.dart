import 'dart:convert';
import 'dart:developer';
import 'dart:math' as math;

import 'package:audioplayers/audioplayers.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:random_numbers/infrastructure/service/lottery_service.dart';
import 'package:random_numbers/infrastructure/service/luckydraw_service.dart';
import 'package:random_numbers/infrastructure/service/share_prefs.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/ui/views/cartoon_animation_view.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/winner_animation_widget.dart';

part 'lottery_event.dart';
part 'lottery_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryBloc extends Bloc<LotteryEvent, LotteryState> {
  late AudioPlayer _audioPlayer;
  // -----------------------------------------------------
  LotteryBloc() : super(const LotteryState()) {
    on<OnChangeSelectedLottey>( _onChangeSelectedLottey );
    on<OnRaffle>( _onRaffle );
    on<OnReadAllLottery>( _onReadAllLottery );
    on<OnRestoreAll>(_onRestoreAll);
    on<OnRaffleAll>(_onRaffleAll);
    on<OnUpdateSelectedLottery>(_onUpdateSelectedLottery);
    on<OnReRaffle>(_onReRaffle);
    on<OnReadVpsWinners> (_onReadVpsWinners);
    on<OnSetVpsWinners>(_onSetVpsWinners);

    _audioPlayer = AudioPlayer();

    add( OnReadAllLottery() );
  }
  // -----------------------------------------------------
  @override
  Future<void> close() async {
    await _audioPlayer.dispose();
    return super.close();
  }
  // -----------------------------------------------------
  void _onChangeSelectedLottey( OnChangeSelectedLottey event, Emitter emit ){
    final index = state.lotteryItems.indexWhere(
      ( lottery ) => lottery.id == event.id
    );
    if ( index < 0) return;

    emit( state.copyWith( selectedLottery: state.lotteryItems[index]) );
  }
  // -----------------------------------------------------
  void _onRaffle( OnRaffle event, Emitter emit )async{
    if ( state.selectedLottery == null ) return;

    SharedPrefs.prefs.remove('winners');

    log('_onRaffle');

    final winners = [...state.selectedLottery!.winners];
    // verificar que todavia queden numeros por rifar.
    if ( winners.length == state.selectedLottery!.winnerCount ){
      return;
    }
 
    final (winner, vpsWinners) = _getNextWinner();
    winners.add( winner );
    final lotteryItems = List<Lottery>.from( state.lotteryItems );
    final index = lotteryItems.indexOf( state.selectedLottery! );

    if ( index < 0) return;
    lotteryItems[index] = lotteryItems[index].copyWith( winners: winners );

    await _displayAnimation();

    final int duration = state.selectedLottery?.duration ?? 2;
    //! si duration != 1 se muestra la segunda animacion del numero ganador
    if ( duration != 1) {
      await _showWinnerDialog(winner);
    } 

    // emitir un nuevo estado con los cambios respectivos.
    final spWinners = List<int>.from( jsonDecode( SharedPrefs.prefs.getString('winners') ?? '[]' ));
    emit( state.copyWith(
      lotteryItems: lotteryItems,
      selectedLottery: lotteryItems[index],
      vpsWinners: spWinners.isEmpty ? vpsWinners : spWinners,
    ));

    // guardar el cambio en la base de datos
    LotteryService().update(lotteryItems[index]);
  }
  // -----------------------------------------------------
  void _onRaffleAll( OnRaffleAll event, Emitter emit )async{
    if ( state.selectedLottery == null ) return;

    final winners = state.selectedLottery!.winners;
    // verificar que todavia queden numeros por rifar.
    if ( winners.length == state.selectedLottery!.winnerCount ){
      return;
    }
 
    winners.addAll( _getAllWinners() );
    final lotteryItems = List<Lottery>.from( state.lotteryItems );
    final index = lotteryItems.indexOf( state.selectedLottery! );

    if ( index < 0) return;
    lotteryItems[index] = lotteryItems[index].copyWith( winners: winners );

    await _displayAnimation();

    // emitir un nuevo estado con los cambios respectivos.
    emit( state.copyWith(
      lotteryItems: lotteryItems,
      selectedLottery: lotteryItems[index],
      vpsWinners: [],
    ));
    await Future.delayed(const Duration( milliseconds: 200));
    _audioPlayer.play(AssetSource('audio-II.mp3'));

    // guardar el cambio en la base de datos
    LotteryService().update(lotteryItems[index]);
  }
  // -----------------------------------------------------
  void _onReadAllLottery( OnReadAllLottery event, Emitter emit ) async{
    try {
      // obtener el listado de items
      final items = await LotteryService().readAll( event.filter);
      
      // buscar el index de la loteria seleccionada si es necesario
      int index = items.indexWhere( (element) => element.id == event.id );
      // obtener la loteria seleccionada.
      final selectedLottery = index >= 0
        ? items[index]
        : null;

      // emitir el nuevo estado
      emit( 
        state.copyWith( 
          lotteryItems: items,
          selectedLottery: selectedLottery
        )
      );
    } catch (e) {
      log( e.toString() );
    }
  }
  // -----------------------------------------------------
  void _onReadVpsWinners(OnReadVpsWinners event, Emitter emit)async{
    try {
      log('Reading numbers');
      LuckyDrawService().readWinNumbers().then((vpsWinners){
        SharedPrefs.prefs.setString('winners', jsonEncode( vpsWinners ));
        add(OnSetVpsWinners(vpsWinners));
        log(vpsWinners.toString());
      });
    } catch (e) {
      log( e.toString(), name: 'LotteryBloc._onReadVpsWinners' );
    }
  }
  // -----------------------------------------------------
  void _onRestoreAll( OnRestoreAll event, Emitter emit ){
    if ( state.selectedLottery == null ) return;

    final index = state.lotteryItems.indexOf( state.selectedLottery! );
    if ( index < 0) return;

    final lotteryItems = List<Lottery>.from( state.lotteryItems );
    lotteryItems[index] = lotteryItems[index].copyWith( winners: [] );

    // emitir un nuevo estado con los cambios respectivos.
    emit( state.copyWith(
      lotteryItems: lotteryItems,
      selectedLottery: lotteryItems[index]
    ));

    // guardar el cambio en la base de datos
    LotteryService().update(lotteryItems[index]);
    add(OnReadVpsWinners());
  }
  // -----------------------------------------------------
  void _onUpdateSelectedLottery( OnUpdateSelectedLottery event, Emitter emit )async{
    final items = List<Lottery>.from( state.lotteryItems );
    final index = items.indexWhere((element) => element.id == event.lottery.id );
    
    // guardar los valores de la nueva loteria en la base de datos
    await LotteryService().update( event.lottery );

    // eliminar la loteria antigua del estado del bloc
    items.removeAt(index);
    // insertar la nueva loteria
    items.insert(index, event.lottery );

    emit(
      LotteryState(
        lotteryItems: items,
        selectedLottery: items[index]
      )
    );
  }
  // -----------------------------------------------------
  void _onReRaffle(OnReRaffle event, Emitter emit){
    final lotteryItems = List<Lottery>.from( state.lotteryItems );
    final index = lotteryItems.indexOf( state.selectedLottery! );

    if ( index < 0) return;
    final winners = List<int>.from( state.selectedLottery!.winners );
    winners.removeAt( event.index );
    lotteryItems[index] = lotteryItems[index].copyWith( winners: winners );

    // emitir un nuevo estado con los cambios respectivos.
    emit( state.copyWith(
      lotteryItems: lotteryItems,
      selectedLottery: lotteryItems[index]
    ));

    // guardar el cambio en la base de datos
    LotteryService().update(lotteryItems[index]);
  }
  // -----------------------------------------------------
  (int, List<int>) _getNextWinner(){
    final random = math.Random( DateTime.now().millisecondsSinceEpoch );

    // obtener los valores disponibles a salir como ganadores
    final availableValues = LotteryService()
      .getLotteryAvailableValues( state.selectedLottery! );

    int winner = 0;
    final vpsWinners = List<int>.from( state.vpsWinners );
    if ( vpsWinners.isNotEmpty ) {
      winner = vpsWinners.first;
      vpsWinners.removeAt(0);
      // si `winner` no se encuentra entre los ganadores disponibles se genera un numero aleatorio
      if ( ! availableValues.contains( winner ) ) {
        final winnerIndex = random.nextInt( availableValues.length );
        winner = availableValues[ winnerIndex ];
      }
      return (winner, vpsWinners);
    }

    // Generar un ganador de forma aleatoria
    final winnerIndex = random.nextInt( availableValues.length );
    winner = availableValues[ winnerIndex ];

    return (winner, []);
  }
  // -----------------------------------------------------
  void _onSetVpsWinners( OnSetVpsWinners event, Emitter emit ){
    emit( state.copyWith( vpsWinners: event.vpsWinners ));
  }
  // -----------------------------------------------------
  List<int> _getAllWinners(){
    final random = math.Random( DateTime.now().millisecondsSinceEpoch );

    // obtener los valores disponibles a salir como ganadores
    final availableValues = LotteryService()
      .getLotteryAvailableValues( state.selectedLottery! );
    
    final vpsWinners = List<int>.from(state.vpsWinners);
    int winnerCount = state.selectedLottery!.winners.length;
    
    int winnerIndex = 0;
    final List<int> winners = [];

    // // recorrer el listado de numeros provenientes del Calculator
    // for (var element in vpsWinners ) {
    //   // Preguntar si hay numeros disponibles para salir y 
    //   // si todavia queda espacio para el siguiente ganador
    //   if (availableValues.isNotEmpty && winnerCount < state.selectedLottery!.winnerCount) {
    //     if (availableValues.contains(element)) {
    //       winners.add(element);
    //       availableValues.remove( element );
    //       winnerCount++;
    //     }
    //   }else{
    //     break;
    //   }
    // }
    int winner = 0;
    while ( availableValues.isNotEmpty && winnerCount < state.selectedLottery!.winnerCount ) {

      if ( vpsWinners.isNotEmpty ) {
        winner = vpsWinners.first;
        vpsWinners.removeAt(0);
        // si `winner` no se encuentra entre los ganadores disponibles se genera un numero aleatorio
        // y se elimina el primer elemento de vpsWinner
        if ( ! availableValues.contains( winner ) ) {
          winnerIndex = random.nextInt( availableValues.length );
          winner = availableValues[ winnerIndex ];
        }
      } 
      // obtener el siguiente numero ganador de forma aleatoria
      else{
        winnerIndex = random.nextInt( availableValues.length );
        winner = availableValues[ winnerIndex ];
      }
      winners.add( winner );

      // si no se permiten duplicados, elimina el winner de los numeros disponibles.
      if ( !state.selectedLottery!.allowDuplicateWinner ) {
        availableValues.remove( winner );
      }
      winnerCount++;
    }

    return winners;
  }
  // -----------------------------------------------------
  /// <h3>[_displayAnimation]</h3> encuensta la duracion de la loteria 
  /// y muestra la animacion si es necesario, de lo contrario solo
  /// reproduce el sonido cuando el numero se muestra de forma instantanea.
  Future<void> _displayAnimation() async{
    //! Animation Dialog
    final int duration = state.selectedLottery?.duration ?? 2;
    // si duration == 1 solo se reproduce el audio-III y no se muestra animacion
    if (duration == 1 ) {
      if ( state.selectedLottery!.soundEffect ) {
        await _audioPlayer.stop();
        _audioPlayer.play(AssetSource('audio-III.mp3'));
      }
    } else{
      // si duration != 1 se muestra la animacion del biombo
      await _showAnimationDialog();
    }
  }
  // -----------------------------------------------------
  Future<void> _showWinnerDialog( int winner )async{
    final context = RouteConfig.context;

    // mostrar el dialogo con la animacion del biombo
    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: ( context, animation, secondaryAnimation ) {
        return WinnerAnimationWidget( 
          winner: winner,
          soundEffect: state.selectedLottery!.soundEffect,
        );
      }, 
    );
  }
  // -----------------------------------------------------
  /// Cuando se presiona el boton de `Sorteo`, esta funcion
  /// muestra el dialogo inicial donde se muestra la
  /// animacion del biombo en caso de que sea necesario.
  Future<void> _showAnimationDialog()async{
    final context = RouteConfig.context;

    final int duration = state.selectedLottery?.duration ?? 2;
    // si duration == 1 el numero se muestra instantaneamente
    if ( duration == 1 ) {
      return;
    }
    // si duration es igual a 2 o 4 espera el tiempo necesario
    if ( duration >= 2 ) {
      Future.delayed(
        Duration( milliseconds: 1000 * duration ),
        ()=> RouteConfig.pop()
      );
    }
    
    // mostrar el dialogo con la animacion del biombo
    await showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: ( context, animation, secondaryAnimation ) {
        return ScaleTransition(
          scale: animation,
          child: CartoonAnimationView(
            duration: duration,
            soundEffect: state.selectedLottery!.soundEffect,
          ),
        );
      }, 
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
