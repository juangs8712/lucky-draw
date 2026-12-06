import 'package:flutter/material.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CustomButtom extends StatelessWidget {
  const CustomButtom({
    super.key,
    required this.label,
    required this.onPressed,
    this.bgColor,
    this.textColor,
  });

  final String label;
  final Color? bgColor;
  final Color? textColor;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final backgroundColor = bgColor ?? theme.primaryColorLight;

    return Container(
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular( 8 )
      ),
      padding: const EdgeInsets.symmetric( horizontal: 7 ),
      child: FittedBox(
        child: Text( 
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            color: textColor ?? theme.primaryColor
          ),
        ),
      )
    ).withFadeOutOnTap( onTap: onPressed );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~