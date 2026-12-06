import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'announcement_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementCubit extends Cubit<AnnouncementState> {
  Timer? _timer;
  // -----------------------------------------------------
  AnnouncementCubit() : super(AnnouncementState()){
    _timer = Timer.periodic( 
      const Duration( seconds: 30 ), 
      (timer) {
        onNextWidget();
      }
    );
  }
  // -----------------------------------------------------
  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
  // -----------------------------------------------------
  void onUpdateData( List<Widget> widgets, List<String> links ){
    final selected = widgets.isEmpty
      ? null
      : widgets[0];
      
    final selectedLink = links.isEmpty
      ? null
      : links[0];
      
    emit(
      state.copyWith( 
        widgets: widgets,
        links: links,
        index: 0,
        selectedWidget: selected,
        selectedLink: selectedLink,
        status: widgets.isEmpty ? FormStatus.initializing : FormStatus.ready 
      ),
    );
  }
  // -----------------------------------------------------
  void onNextWidget(){
    if ( state.status == FormStatus.initializing) {
      emit(
        state.copyWith( 
          status: state.widgets.isEmpty 
            ? FormStatus.empty 
            : FormStatus.ready
        )
      );
      return;
    }

    if ( state.status == FormStatus.empty ) {
      return;
    }
    
    int index = state.index + 1;
    index = index % state.widgets.length;
    final selectedLink = state.links.length > index 
      ? state.links[index]
      : null;

    emit(
      state.copyWith(
        selectedWidget: state.widgets[index],
        selectedLink: selectedLink,
        index: index,
      )
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~