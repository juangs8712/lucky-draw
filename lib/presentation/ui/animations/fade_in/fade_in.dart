import 'package:flutter/material.dart';

part 'fade_in_impl.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
extension FadeIn on Widget {
  /// Hace un efecto de zoom out como respuesta al evento [onTapDown].
  /// 
  /// Hace el efecto contrario de *zoom in* al liberar el tap.
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  Widget get withFadeIn => FadeInAnimation(
    child: this,
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~