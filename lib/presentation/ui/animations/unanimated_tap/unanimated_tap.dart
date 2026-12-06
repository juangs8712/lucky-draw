import 'package:flutter/material.dart';

part 'unanimated_tap_impl.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
extension UnanimatedTap on Widget {
  /// Ejecuta una funcion en  respuesta a un tap sin ningun tipo de animacion
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  Widget withUnanimatedTap({ void Function()? onTap}) => _UnanimatedTapImpl(
    onTap: onTap,
    child: this,
  );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~