
part of 'zoom_out_on_tap.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Hace un efecto de zoom out como respuesta al evento [onTapDown].
/// 
/// Hace el efecto contrario de *zoom in* al liberar el tap.
/// 
/// La funcion [onTap] es la funcion a ejecutar cuando se completa el
/// evento [onTap]
class ZoomOutOnTapAnimation extends StatefulWidget {
  /// Hace un efecto de zoom out como respuesta al evento [onTapDown].
  /// 
  /// Hace el efecto contrario de *zoom in* al liberar el tap.
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  const ZoomOutOnTapAnimation({
    super.key, 
    required this.child,
    this.onTap
  });

  final Widget child;
  final void Function()? onTap;
  @override
  State<ZoomOutOnTapAnimation> createState() => _ZoomOutOnTapAnimationState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _ZoomOutOnTapAnimationState extends State<ZoomOutOnTapAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this, 
      duration: const Duration( milliseconds: 80 )
    );

    _scale = Tween(
      begin: 1.0,
      end: 0.95,
    ).animate( _controller, );
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return InkWell(
      focusColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,

      onTapDown: (details) => _controller.forward(),
      onTapUp: (details) => _controller.reverse(),
      onTapCancel: () => _controller.reverse(),
      onTap: widget.onTap,

      child: AnimatedBuilder(
        animation: _scale, 
        builder: ( _, __ ) { 
          return Transform.scale(
            scale: _scale.value,
            child: widget.child,
          );
        },
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~