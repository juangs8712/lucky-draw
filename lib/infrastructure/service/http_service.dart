import 'dart:developer';
import 'package:http/http.dart' as http;
import 'share_prefs.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HttpService{

  static final _client = http.Client();

  // -----------------------------------------------------
  static http.Client  get client => _client; 

  // -----------------------------------------------------
  /// Realizar una petición http.get.
  /// 
  /// [path] - Path de la ruta al cual se le va a realizar la petición http.
  /// 
  /// [queryParameters] - Opcional. Query a enviar en los parámetros en caso de que sea necesario.
  ///  
  /// La funcion devuelve un http.Response.
 
  static Future<http.Response> read( String base, String path, [ Map<String, String>? queryParameters ] ) async{
    try {      
      final url = buildUri( base, path, queryParameters );
      // realizacion la peticion
      final resp = await _client.get( url, headers: _getHeaders );
      return resp;
    } catch (e) {
      log( e.toString(), name: 'HttpService.read' );
      throw ( e.toString() );
    }
  }
  
  // -----------------------------------------------------
  /// Realizar una petición http.post.
  /// 
  /// [path] - Path de la ruta al cual se le va a realizar la petición http.
  /// 
  /// [body] - Mapa con la informacion a enviar el body de la request.
  /// 
  /// La funcion devuelve un http.Response.
  static Future<http.Response> post( String base, String path, String body ) async{
    try {
      final url = buildUri( base, path );
      final resp = await _client.post( 
        url, 
        headers: _getHeaders,
        body:  body
      );

      return resp;
    } catch (e) {
      log( e.toString() );
      throw ( e.toString() );
    }
  }
  // -----------------------------------------------------
  /// Realizar una petición http.put.
  /// 
  /// [path] - Path de la ruta al cual se le va a realizar la petición http.
  /// 
  /// [body] - Mapa con la informacion a enviar el body de la request.
  /// 
  /// La funcion devuelve un http.Response.
  static Future<http.Response> put( String base, String path, String body ) async{
    try {
      final url = buildUri( base, path );
      
      final resp = await _client.put( 
        url, 
        headers: _getHeaders,
        body: body 
      );

      return resp ;
    } catch (e) {
      log( e.toString() );
      throw ( e.toString() );
    }
  }
  // -----------------------------------------------------
  /// Realizar una petición http.delete.
  /// 
  /// [path] - Path de la ruta al cual se le va a realizar la petición http.
  /// 
  /// [body] - Mapa con la informacion a enviar el body de la request.
  /// 
  /// La funcion devuelve un http.Response.
  static Future<http.Response> delete( String base, String path ) async{
    try {
      final url = buildUri( base, path );
      
      final resp = await _client.delete( 
        url, 
        headers: _getHeaders,
      );

      return resp ;
    } catch (e) {
      log( e.toString() );
      throw ( e.toString() );
    }
  }
  // -----------------------------------------------------
  /// Busca cualquier mensaje de error dentro de la response y 
  /// devuelve el mismo decodificado como un String.
  static String?  getErrorString ( Map<String, dynamic> resp ){
    final List<dynamic>? errors = resp['errors'];

    String? ans;
    String errorList = '';

    if ( errors != null ) {
      for (var element in errors) { 
        errorList += element['msg'] + '; ';
      }
      ans = errorList;
      
    }else {
      ans = resp['msg'];
    }

    return ans;
  }
  // -----------------------------------------------------
  /// Obtener el token de autenticacion de usuario
  /// en caso de existir alguno.
  static String? get token => SharedPrefs.prefs.getString( 'token' );
  // -----------------------------------------------------
  static Map<String, String> get _getHeaders => { 
    'Content-Type': 'application/json; charset=UTF-8',
    'Authorization': 'Bearer ${token ?? ''}'
  };
  // -----------------------------------------------------
  static Uri buildUri(  String base, String path, [ Map<String, dynamic>? queryParameters ] ){
    final uri = Uri.parse( '$base$path' );
    return uri
      .replace(
        path: path,
        queryParameters: queryParameters
      );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~