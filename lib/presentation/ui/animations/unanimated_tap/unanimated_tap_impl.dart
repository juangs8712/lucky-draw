
part of 'unanimated_tap.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Hace un efecto de zoom out como respuesta al evento [onTapDown].
/// 
/// Hace el efecto contrario de *zoom in* al liberar el tap.
/// 
/// La funcion [onTap] es la funcion a ejecutar cuando se completa el
/// evento [onTap]
class _UnanimatedTapImpl extends StatelessWidget {
  /// Hace un efecto de zoom out como respuesta al evento [onTapDown].
  /// 
  /// Hace el efecto contrario de *zoom in* al liberar el tap.
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  const _UnanimatedTapImpl({
    required this.child,
    this.onTap
  });

  final Widget child;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      focusColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: child,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~