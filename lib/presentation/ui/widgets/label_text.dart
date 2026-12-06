
import 'package:flutter/material.dart';

import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/views/lottery_settings_widgets/help_dialog_content.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LabelText extends StatelessWidget {
  const LabelText( 
    this.label, {
      super.key,
      this.padding = const EdgeInsets.symmetric( vertical: 7 ),
      this.style,
      this.help
    }
  );

  final String label;
  final EdgeInsetsGeometry padding;
  final TextStyle? style;
  final String? help;

  @override
  Widget build(BuildContext context) {
    final textStyle = style ?? lightTS.h5;
    final textWidth = AppTextStyles.getStringWidth( label, textStyle );
    bool useExpanded = 300 < textWidth;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if ( ! useExpanded )
          _buildText(textStyle),

        if ( useExpanded )
          Expanded(child: _buildText(textStyle)),
    
        if ( help != null )...[
          SizedBox(
            height: 30,
            width: 30,
            child: IconButton(
              icon: Icon( Icons.help_outline , color: colorPalette.colorScheme?.tertiaryContainer, size: 15,),
              onPressed: () => _onPressed( help! ),
            ),
          )
        ],
      ],
    );
  }
  // -----------------------------------------------------
  Padding _buildText(TextStyle textStyle) {
    return Padding(
        padding: padding,
        child: Text( 
          label,
          style: textStyle, 
        ),
      );
  }
  // -----------------------------------------------------
    // -----------------------------------------------------
  /// Respuesta al evento onPressed del *[ FloatingActionButton ]*.
  void _onPressed( String help ){
    final context = RouteConfig.context;
    showGeneralDialog(
      context: context, 
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration( milliseconds: 250 ),
      pageBuilder: ( context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: HelpDialogContent(help: help)
        );
      }, 
      
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~