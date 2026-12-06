import 'dart:convert';
import 'dart:developer';

import 'package:random_numbers/domain/repositories/login_repository.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/base_url_source.dart';
import 'package:random_numbers/infrastructure/service/http_service.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LoginVpsEtecsa implements LoginRepository{
  @override
  final String base;
  // -----------------------------------------------------
  LoginVpsEtecsa() : base = baseVpsEtecsa;
  // -----------------------------------------------------

  @override
  Future<String> login(String user, String password) async{
    try {
      final data = {"username": user, "password": password};
      final resp = await HttpService.post( 
        base,
        '/api/login',
        jsonEncode( data )
      );

      final body = jsonDecode( resp.body );
      if ( resp.statusCode == 200 ) {
        return body['token'];
      }else {
        log( resp.statusCode.toString(), name: 'LoginVpsEtecsa.login.statusCode' );
        throw body['message'];
      }
    } catch (e) {
      log( e.toString(), name: 'LoginVpsEtecsa.login' );
      throw ( e.toString() );
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~