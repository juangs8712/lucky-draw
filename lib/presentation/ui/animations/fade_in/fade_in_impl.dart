
part of 'fade_in.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class FadeInAnimation extends StatefulWidget {
  const FadeInAnimation({
    super.key, 
    required this.child,
  });

  final Widget child;
  @override
  State<FadeInAnimation> createState() => _FadeInAnimationState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _FadeInAnimationState extends State<FadeInAnimation> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this, 
      duration: const Duration( milliseconds: 500 )
    );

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
      animation: _opacity, 
      builder: ( _, __ ) { 
        return Opacity(
          opacity: _opacity.value,
          child: widget.child,
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~