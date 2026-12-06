import 'dart:developer';
import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/infrastructure/service/login_service.dart';
import 'package:random_numbers/infrastructure/service/share_prefs.dart';

part 'login_event.dart';
part 'login_state.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<OnLogin>( _onLogin );
    
    String userName =  Platform.isAndroid 
      ? 'roulette2'
      : 'roulette2ios';
    
    add( OnLogin( userName, 'desarrollo' ) );
  }
  // -----------------------------------------------------
  void _onLogin( OnLogin event, Emitter<LoginState> emit ) async {
    try {
      final token = await LoginService()
        .login(event.user, event.password );
      SharedPrefs.prefs.setString('token', token);
      emit( LoginState( loginStatus: LoginStatus.authenticated ) );
    } catch (e) {
      log(e.toString());
      SharedPrefs.prefs.remove('token');
      emit( LoginState( loginStatus: LoginStatus.error, errorMessage: e.toString() ) );
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~