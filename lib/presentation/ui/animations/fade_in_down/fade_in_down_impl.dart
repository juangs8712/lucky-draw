
part of 'fade_in_down.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class FadeInDownAnimation extends StatefulWidget {
  const FadeInDownAnimation({
    super.key, 
    required this.child,
  });

  final Widget child;
  @override
  State<FadeInDownAnimation> createState() => _FadeInAnimationState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _FadeInAnimationState extends State<FadeInDownAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _moveDown;
  late final Animation<double> _opacity;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this, 
      duration: const Duration( milliseconds: 500 )
    );

    _moveDown = Tween(
      begin: -15.0,
      end: 0.0,
    ).animate( _controller, );
    _opacity = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate( _controller, );
    _controller.forward();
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
    return AnimatedBuilder(
      animation: _moveDown, 
      builder: ( _, __ ) { 
        return Transform.translate(
          offset: Offset(0, _moveDown.value),
          child: Opacity(
            opacity: _opacity.value,
            child: widget.child
          ),
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~