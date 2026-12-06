import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// <h3>[TemplateView]</h3>
/// 
/// This is a template for the app's views.
/// It shows a header with a close button, a centered title and trailing action.
/// Furthermore it show a widget with the view content.
/// 
/// - @param *title:* Title to show centered in the header.
/// - @param *actionLabel:* Label for the trailing action.
/// - @param *content:* Content of the view.
/// - @param *onPressedAction:* Function in response to the onPressed event of the action.
/// 
class TemplateView extends StatelessWidget {
  const TemplateView({
    super.key,
    required this.title,
    required this.actionLabel,
    required this.content,
    this.subHeader,
    this.onPressedAction,
  });

  final String title;
  final String actionLabel;
  final Widget content;
  final Widget? subHeader;
  final void Function()? onPressedAction;
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineMedium;
    final actionLabelText = Text( actionLabel, style: style );

    return Scaffold(
      backgroundColor: colorPalette.neutral,
      body: SafeArea(
        child: Column(
          children: [

            // header of the view
            Row(
              children: [
                const SizedBox( width: 10,),
                
                // close button
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 28, ),
                  onPressed: () => context.pop(), 
                ),
                
                // View title
                Expanded(
                  child: Text(
                    title, 
                    textAlign: TextAlign.center,
                    style: style,
                  )
                ),
                
                // Top right Action
                SizedBox(
                  height: 48,
                  child: TextButton(
                    onPressed: onPressedAction, 
                    child: onPressedAction != null
                      ? actionLabelText
                      : Opacity( 
                          opacity: 0.6,
                          child: actionLabelText,
                        ),
                  ),
                ),
                const SizedBox( width: 10,),
              ],
            ),

            if ( subHeader != null )
              subHeader!,

            Expanded(
              child: Container(
                decoration: _buildDecoration(),
                child: content
              )
            ),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------
  /// BoxDecoration with borderRadius only on top and netral color.
  BoxDecoration _buildDecoration() => const BoxDecoration(
      color: Color(0xFFF4F4F4),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      ));
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~