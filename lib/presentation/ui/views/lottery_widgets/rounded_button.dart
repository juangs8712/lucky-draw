import 'package:flutter/material.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';


// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class RoundedButton extends StatelessWidget {
  const RoundedButton({
    super.key,
    required this.text,
    required this.bgColor,
    required this.textColor,
    this.fontSize = 15,
    this.size = 100,
    this.onTap,
  });

  final String text;
  final Color bgColor;
  final Color textColor;
  final double fontSize;
  final double size;
  final void Function()? onTap;
  
  @override
  Widget build(BuildContext context) {
    // se usan dos Containers ya que el primero tiene el background color
    // y el otro contiene el Texto que es al que se le aplica la animacion del
    // FadeOut como respuesta al evento onTap
    return Container(
        height: size,
        width: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bgColor,
        ),
        margin: const EdgeInsets.symmetric( horizontal: 5 ),
        child: Container(
          height: size,
          width: size,
          alignment: Alignment.center,
          padding: const EdgeInsets.all( 5 ),
          child: FittedBox(
            child: Text(
              text,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: fontSize,
              ),
            ),
          ),
        ).withFadeOutOnTap( onTap: onTap ),
      );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~