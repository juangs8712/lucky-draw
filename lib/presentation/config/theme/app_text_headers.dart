
part of 'app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// <h3>AppTextStyles</h3>
/// 
/// Configure a set of TextStyles from h1 to h6.
/// 
/// @param - [color] - Color for the textStyle.
/// 
/// @param - [fontWeight] - FontWeight for the style with `FontWeight.w400` as default.
/// 
/// @param - [fontFamily] - Optional parameter which set up the fontFamily of the style.
/// 
@immutable
class AppTextStyles {
  final Color color;
  final FontWeight fontWeight;
  final String? fontFamily;
  // -----------------------------------------------------
  /// <h3>AppTextStyles</h3>
  /// 
  /// Configure a set of TextStyles from h1 to h6.
  /// 
  /// @param - [color] - Color for the textStyle.
  /// 
  /// @param - [fontWeight] - FontWeight for the style with `FontWeight.w400` as default.
  /// 
  /// @param - [fontFamily] - Optional parameter which set up the fontFamily of the style.
  /// 
  const AppTextStyles({
    required this.color,
    this.fontWeight = FontWeight.w400,
    this.fontFamily,
  });
  // -----------------------------------------------------
  /// TextStyle with default fontSize of 40.
  TextStyle get h1 => TextStyle( color: color, fontSize: 40, fontWeight: fontWeight, fontFamily: fontFamily );

  /// TextStyle with default fontSize of 32.
  TextStyle get h2 => TextStyle( color: color, fontSize: 32, fontWeight: fontWeight, fontFamily: fontFamily );

  /// TextStyle with default fontSize of 24.
  TextStyle get h3 => TextStyle( color: color, fontSize: 24, fontWeight: fontWeight, fontFamily: fontFamily );

  /// TextStyle with default fontSize of 18.
  TextStyle get h4 => TextStyle( color: color, fontSize: 18, fontWeight: fontWeight, fontFamily: fontFamily );

  /// TextStyle with default fontSize of 14.
  TextStyle get h5 => TextStyle( color: color, fontSize: 16, fontWeight: fontWeight, fontFamily: fontFamily );

  /// TextStyle with default fontSize of 12.
  TextStyle get h6 => TextStyle( color: color, fontSize: 14, fontWeight: fontWeight, fontFamily: fontFamily );

  // -----------------------------------------------------
  /// This function return the width of the [text] parameter String.
  static double getStringWidth( String text, TextStyle? style){

    final textSpan = TextSpan(
      text: text, 
      style: style
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    final size = textPainter.size;

    return size.width;
  }
  // -----------------------------------------------------
  AppTextStyles copyWith({
    Color? color,
    FontWeight? fontWeight,
    String? fontFamily,
  }) => AppTextStyles(
      color:      color      ?? this.color,
      fontWeight: fontWeight ?? this.fontWeight,
      fontFamily: fontFamily ?? this.fontFamily,
    );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~