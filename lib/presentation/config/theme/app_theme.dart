import 'package:flutter/material.dart';

part 'color_palette.dart';
part 'app_text_headers.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
// const _customColor = Color( 0xFFEB506B );
// -----------------------------------------------------
const colorPalette = ColorPalette(
  primaryColor            : Color( 0xFFEB506B ),
  primaryColorLight       : Color( 0xFFF6DDE1 ),
  primaryColorDark        : Color( 0xFF3874CB ),
  scaffoldBackgroundColor : Color( 0xFFF4F4F4 ),
  neutral                 : Color( 0xFF373946 ),
  textLight               : Color( 0xFFFFFFFF ),
  textDark                : Color( 0xFF000000 ),

  colorScheme             : ColorScheme.light(
    primary               : Color( 0xFFE65B2E ),
    secondary             : Color( 0xFF3D1447 ),
    tertiary              : Color( 0xFF0B9F2B ), 
    surface               : Color( 0xFFFFFFFF ),
    error                 : Color( 0xFFB00020 ),
    onPrimary             : Color( 0xFFFFFFFF ),
    onSecondary           : Color( 0xFFFFFFFF ),
    onSurface             : Color( 0xFF000000 ),
    onError               : Color( 0xFFFFFFFF ),
    brightness            : Brightness.light,
    primaryContainer      : Color( 0xFFECECEC ),
    primaryFixed          : Color(0xFFDBDBDB),
    onPrimaryContainer    : Color( 0xFF1B85F3 ),
    secondaryContainer    : Color( 0xFFA4A4A4 ),
    secondaryFixed        : Color( 0xFF959595 ),
    onSecondaryContainer  : Color( 0xFFD1E6FF ),
    tertiaryContainer     : Color( 0xFF7E7E7E ),
  ), 
);
// -----------------------------------------------------
final primaryTS = AppTextStyles(
  color:    colorPalette.primaryColor, 
  fontWeight: FontWeight.w900,
);
final darkTS = primaryTS.copyWith( color: colorPalette.neutral );
final lightTS = primaryTS.copyWith( color: colorPalette.colorScheme?.secondaryContainer);
final extraLightTS = primaryTS.copyWith( color: Colors.white );
// -----------------------------------------------------

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AppTheme{
  final bool useDarkTheme;

  // -----------------------------------------------------
  AppTheme({ 
    this.useDarkTheme = false,
  });
  // -----------------------------------------------------
  ThemeData getTheme(){
    return ThemeData(
      useMaterial3: true,
      // colorSchemeSeed: _colorThemes[selectedColor],
      brightness: useDarkTheme ?  Brightness.dark : Brightness.light,
      listTileTheme: ListTileThemeData( iconColor: colorPalette.primaryColor ),
      primaryColor: colorPalette.primaryColor,
      primaryColorLight: colorPalette.primaryColorLight,
      primaryColorDark: colorPalette.primaryColorDark,
      secondaryHeaderColor: colorPalette.neutral,
      scaffoldBackgroundColor: colorPalette.scaffoldBackgroundColor,

      appBarTheme: AppBarTheme(
        backgroundColor: colorPalette.primaryColor,
      ),

      dividerTheme: const DividerThemeData().copyWith(
        color: colorPalette.primaryColor.withValues(alpha: 0.2),
        thickness: 0.5,
      ),

      // configuracion del FloatingActionButtons
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorPalette.primaryColor,
        elevation: 0,
        shape: const CircleBorder(),
        sizeConstraints: const BoxConstraints(
          minWidth:  45,
          minHeight: 45,
          maxWidth: 50,
          maxHeight: 50,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric( horizontal: 10, vertical: 8 ),
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular( 10 )
        ),
        focusedBorder: OutlineInputBorder( 
          borderSide: BorderSide(color: colorPalette.primaryColor ),
          borderRadius: BorderRadius.circular(7),
        ),
      ),

      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          iconSize: 30,
          foregroundColor: Colors.white,
          disabledForegroundColor: Colors.white.withValues( alpha: 0.4),
        )
      ),

      // TextTheme
      textTheme: TextTheme(
        titleLarge:  primaryTS.h4,
        titleMedium: primaryTS.h5,
        titleSmall:  primaryTS.h6,

        headlineLarge:  extraLightTS.h4,
        headlineMedium: extraLightTS.h5,
        headlineSmall:  extraLightTS.h6,
      ),

      // switchTheme: SwitchThemeData(
      //   thumbColor: (MaterialStateColor)
      // )
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~