import 'package:flutter/material.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  /// Estilos para entrada de texto.
  /// 
  /// Clase donde se definen varios métodos para la configuración
  /// de estilos en los cuadros de edición.
class CustomInputDecorations {
  // -----------------------------------------------------
  /// Estilo para entrada de texto.
  /// 
  /// Estilo para la entrada de textos con bordes cuadrados en negro.
  static InputDecoration rectInputDecoration({ 
    String? hint, 
    String? labelText, 
    String? helperText, 
    String? errorText,
    Widget? prefix,
    Widget? suffix, 
  }) {

    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric( horizontal: 10, vertical: 8),
      border: const OutlineInputBorder( borderSide: BorderSide(color: Colors.grey)),
      hintText:    hint,
      labelText:   labelText,
      prefixIcon:  prefix,
      suffixIcon:  suffix,
      helperText:  helperText,
      errorText: errorText,
      labelStyle:  const TextStyle( color: Colors.black54 ),
      hintStyle:   const TextStyle( color: Colors.black45 ),
      helperStyle: const TextStyle( color: Colors.grey, fontSize: 11 ),
    );
  }
  // -----------------------------------------------------
  /// Estilo para entrada de texto.
  /// 
  /// Estilo para la entrada de textos sin bordes exteriores.
  static InputDecoration roundInputDecoration({ 
    String? hint, 
    String? labelText, 
    String? helperText,
    String? errorText,
    Widget? prefix, 
    Widget? suffix,
    Color?  fillColor = Colors.transparent,
  }) {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(  vertical: 8 ),
      border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular( 10 )
        ),
        focusedBorder: OutlineInputBorder( 
          borderSide: const BorderSide(color: Colors.transparent ),
          borderRadius: BorderRadius.circular(5),
        ),
      filled: true,
      fillColor: fillColor,
      hintText    : hint,
      labelText   : labelText,
      helperText  : helperText,
      prefixIcon  : prefix,
      suffixIcon  : suffix,
      errorText   : errorText,
      labelStyle  : const TextStyle( color: Colors.grey, fontSize: 14 ),
      hintStyle   : const TextStyle( color: Color.fromARGB(255, 236, 231, 231), fontSize: 16 ),
      helperStyle : const TextStyle( color: Colors.grey, fontSize: 13 ),
      errorStyle  : const TextStyle( color: Colors.red,  fontSize: 13 ),
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
