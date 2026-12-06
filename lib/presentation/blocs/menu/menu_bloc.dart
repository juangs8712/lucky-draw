import 'package:flutter/material.dart';

import 'package:bloc/bloc.dart';

part 'menu_event.dart';
part 'menu_state.dart';
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class MenuBloc extends Bloc<MenuEvent, MenuState> {
  MenuBloc({ required AnimationController menuController }) 
  : super(MenuState( menuController: menuController )) {
    on<OpenMenuEvent>(_onOpenMenuEvent);
    on<CloseMenuEvent>(_onCloseMenuEvent);
    on<SetPageMenuEvent>(_onSetPageMenuEvent);
    on<SetPageIndexEvent>(_onSetPageIndexEvent);
  }
  // -----------------------------------------------------
  void _onCloseMenuEvent(CloseMenuEvent event, Emitter<MenuState> emit){
    emit(state.copyWith( isOpen: false ));
    state.menuController.reverse();
  }
  // -----------------------------------------------------
  void _onOpenMenuEvent( OpenMenuEvent event, Emitter<MenuState> emit){
    emit(state.copyWith( isOpen: true ));
    state.menuController.forward();
  }
  // -----------------------------------------------------
  void _onSetPageMenuEvent( SetPageMenuEvent event, Emitter<MenuState> emit){
    emit( state.copyWith( currentPage: event.currentPage ) );
  }
  // -----------------------------------------------------
  void _onSetPageIndexEvent( SetPageIndexEvent event, Emitter<MenuState> emit ){
    emit( state.copyWith( currentPageIndex: event.currentPageIndex) );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~