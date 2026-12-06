
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/ui/views/home_widgets/sort_list_widget.dart';
// import 'package:random_numbers/presentation/ui/views/lottery_content.dart';
import 'package:random_numbers/presentation/ui/views/lottery_settings_widgets/desing_theme.dart';
import 'package:random_numbers/presentation/ui/views/remove_ads_screen_view.dart';
import 'package:random_numbers/presentation/ui/views/lottery_view.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/audio_management_widget.dart';
import 'package:random_numbers/presentation/ui/views/unlock_themes_screen_view.dart';

import 'package:random_numbers/presentation/ui/views/views.dart';

part 'routes_def.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// [RouteConfig] En esta clase se define la configuración de rutas de la aplicación,
/// la cual se encuentra en el [router].
/// 
/// La clase incorpora además varias funciones básicas que permiten obtener 
/// el context, navegar a una ruta diferente u obtener un bloc o cubit 
/// que se encuentre expuesto en el context de la aplicación.
/// 
/// ---
/// *Funciones que implementa la clase y ejemplos de uso:*
/// -----
/// 
/// *Funciones para obtener y observar un Bloc o Cubit*
/// ```
/// static T readBloc<T>([ bool listen = false ]);
/// static T watchBloc<T>([ bool listen = false ]); 
/// ```
/// 
/// ---
/// *Reemplazar la ruta actual por una nueva*
/// ```
/// RouteConfig.go('/nombre-de-ruta');
/// ```
/// 
/// ---
/// *Navegar a una nueva ruta sin reemplazar la ruta actual*
/// ```
/// RouteConfig.push('/nombre-de-ruta');
/// ```
/// 
/// ---
/// *Navegar a la página anterior cuando hay más de una ruta en el stack.*
/// ```
/// RouteConfig.pop();
/// ```
/// 
/// ---
/// *Ejemplo de uso desde una función sin acceso al context.*
/// ```
/// void _onShowalertAfterDelay() async{
///     await Future.delayed( const Duration(milliseconds: 1000 ));
/// 
///     showDialog(
///       context: RouteConfig.context, 
///       builder:  ( context ){
///         return AlertDialog(
///           title: Text(context.l10n.pressure_server_connection),
///           body: const SizedBox(),
///         );
///       }
///     );
///   }
/// ```
/// 
class RouteConfig{
  static BuildContext get context => router.configuration.navigatorKey.currentContext!;

  static final RouteConfig _singleton = RouteConfig._internal();

  static final GoRouter router = _routes;


  // -----------------------------------------------------
  factory RouteConfig() => _singleton;

  // -----------------------------------------------------
  RouteConfig._internal();

  // -----------------------------------------------------
  static void go( String location ){
    context.go( location );
  }
  // -----------------------------------------------------
  static void push(String location){
    context.push(location);
  }
  // -----------------------------------------------------
  static void pop(){
    if ( context.canPop() ) {
      context.pop();
    }
  }
  // -----------------------------------------------------
  // static BuildContext getContext()=>
  //   router.configuration.navigatorKey.currentContext!;

  // -----------------------------------------------------
  static T readBloc<T>([ bool listen = false ]) {
    // final context = getContext();
    return context.read<T>();
  }
  // -----------------------------------------------------
  static T watchBloc<T>([ bool listen = false ]) {
    // final context = getContext();
    return context.watch<T>();
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// -----------------------------------------------------
/// Esta función devuelve un [ CustomTransitionPage ] para realizar 
/// una transición de página.
/// 
/// La misma utiliza un [ Transform.translate ]
/// como animación de transición.
/// 
Page<dynamic> _translateAnimationPageBuilder(BuildContext context, GoRouterState state, Widget child ){
  final height = MediaQuery.sizeOf(context).height;

  return CustomTransitionPage(
    child: child, 
    transitionsBuilder: ( context, animation, secondaryAnimation, child) { 
      return Transform.translate(
        offset: Offset(0, height - (animation.value * height)),
        child: child,
      );
    }
  );
}
// -----------------------------------------------------
