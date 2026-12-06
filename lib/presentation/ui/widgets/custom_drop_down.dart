import 'package:flutter/material.dart';
import 'package:random_numbers/presentation/ui/animations/animations.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CustomDropdown<T> extends StatefulWidget {
  final T? value;
  final List<CustomDropdownItem<T>> items;

  const CustomDropdown({
    super.key, 
    required this.value,
    required this.items,
  });

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _CustomDropdownState<T> extends State<CustomDropdown<T>> {
  OverlayEntry? _overlayEntry;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium
      ?.copyWith( fontWeight: FontWeight.w700);

    return Text( 
      widget.value.toString(),
      style: style,
    ).withFadeOutOnTap(
        onTap: ()=> _overlayEntry = _showOverlay()
      );
  }

  // -----------------------------------------------------
  OverlayEntry _showOverlay() {
    final width = MediaQuery.sizeOf(context).width;
    final right = ( width - 300 ) / 2.0 - 20;
    final overlayState = Overlay.of(context);
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final offset = renderBox.localToGlobal(Offset.zero);

    OverlayEntry overlayEntry = OverlayEntry(
      builder: (context){
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              const SizedBox.expand().withFadeOutOnTap(
                onTap: () {
                  _overlayEntry?.remove();
                  _overlayEntry = null;
                },
              ),
              Positioned(
                top: offset.dy + renderBox.size.height,
                right: right,
                
                // seccion para dibujar el menu
                child: Container(
                  width: 150,
                  decoration: _buildMenuDecoration(),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: widget.items.map(
                      (e) => Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric( horizontal: 15, vertical: 5 ),
                        decoration: BoxDecoration(
                          border: e == widget.items.last
                            ? null
                            : Border(bottom: BorderSide(color: Colors.grey.withValues( alpha: 0.5)))
                        ),
                        child: e.child,
                      ).withFadeOutOnTap(
                        onTap: (){
                          _overlayEntry?.remove();
                            _overlayEntry = null;
                            e.onTap?.call();
                        }
                      )
                    ).toList(),
                  )
                ),
              ),
            ],
          ),
        );
      }
    );

    overlayState.insert(overlayEntry);

    return overlayEntry;
  }
  // -----------------------------------------------------
  BoxDecoration _buildMenuDecoration() => BoxDecoration(
    color: const Color(0xFF494340),
    border: Border.all(
      width: 2,
      color: Colors.white24
    ),
    boxShadow: const [
      BoxShadow( color: Colors.black87, blurRadius: 5)
    ],
    borderRadius: BorderRadius.circular(10),
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CustomDropdownItem<T>{
  final Widget child;
  final T value;
  final void Function()? onTap;

  CustomDropdownItem({required this.child, required this.value, required this.onTap});
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
