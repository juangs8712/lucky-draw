import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /// Implementa diálogos básicos como SimpleDialog, AlertDialog y ShowSnackBar.
class CustomDialogs{

// -----------------------------------------------------
  /// Muestra un dialogo de tipo AlertDialog.
  static Future<void> dialogBuilder({
    required Widget content,
    Widget? title,
    List<Widget>? actions,
    bool barrierDismissible = true,
  }) {

    final context = RouteConfig.context;

    Widget dialog;
    if ( Platform.isIOS || Platform.isMacOS ) {
      dialog = CupertinoAlertDialog( 
        title: title,
        content: content,
        actions: actions ?? [],
      );
    } else {
      dialog = AlertDialog( 
        title: title,
        content: content,
        actions: actions,
      );
    }
    return showGeneralDialog(
      context: context, 
      barrierDismissible: barrierDismissible,
      barrierLabel: '',
      transitionDuration: const Duration( milliseconds: 250 ),
      pageBuilder: ( context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: dialog
        );
      }, 
    );
  }
  // -----------------------------------------------------
  /// Lanza un cuadro de dialogo que muestra un
  /// listado de opciones a seleccionar.
  static Future<String?> simpleDialogBuilder({ 
    required Map<String, String> optionList ,
    Widget? title,
    TextStyle? style
  })async {
    final textStyle = style ?? darkTS.h5;
    final context = RouteConfig.context;

    return showDialog<String>(
      context: context,
      builder: (BuildContext context) {

        return SimpleDialog(
          title: title,
          children: optionList.keys.map(( key ) 
            => SimpleDialogOption(
              onPressed: () => Navigator.pop( context, optionList[ key ]),
              child: Text( key, style: textStyle )
            )
          ).toList(),
        );
      }
    );
  }

  // -----------------------------------------------------
  static Future<void> customSnackbar( {
    required Widget content,
    SnackBarAction? action
  } ) async{

    final context = RouteConfig.context;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: content, 
      duration: const Duration(milliseconds: 4000 ),
      action: action ));
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~