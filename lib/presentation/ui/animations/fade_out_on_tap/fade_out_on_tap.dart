import 'package:flutter/material.dart';

part 'fade_out_on_tap_impl.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
extension FadeOutOnTap on Widget {
  /// Hace un efecto de zoom out como respuesta al evento [onTapDown].
  /// 
  /// Hace el efecto contrario de *zoom in* al liberar el tap.
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  Widget withFadeOutOnTap({ void Function()? onTap}) => FadeOutOnTapAnimation(
    onTap: onTap,
    child: this,
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~