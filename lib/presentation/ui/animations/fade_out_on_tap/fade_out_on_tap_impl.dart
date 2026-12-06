
part of 'fade_out_on_tap.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Hace un efecto de zoom out como respuesta al evento [onTapDown].
/// 
/// Hace el efecto contrario de *zoom in* al liberar el tap.
/// 
/// La funcion [onTap] es la funcion a ejecutar cuando se completa el
/// evento [onTap]
class FadeOutOnTapAnimation extends StatefulWidget {
  /// Hace un efecto de zoom out como respuesta al evento [onTapDown].
  /// 
  /// Hace el efecto contrario de *zoom in* al liberar el tap.
  /// 
  /// La funcion [onTap] es la funcion a ejecutar cuando se completa el
  /// evento [onTap]
  const FadeOutOnTapAnimation({
    super.key, 
    required this.child,
    this.onTap
  });

  final Widget child;
  final void Function()? onTap;
  @override
  State<FadeOutOnTapAnimation> createState() => _FadeOutOnTapAnimationState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _FadeOutOnTapAnimationState extends State<FadeOutOnTapAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this, 
      duration: const Duration( milliseconds: 80 )
    );

    _opacity = Tween(
      begin: 1.0,
      end: 0.7,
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
        animation: _opacity, 
        builder: ( _, __ ) { 
          return Opacity(
            opacity: _opacity.value,
            child: widget.child,
          );
        },
      ),
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~