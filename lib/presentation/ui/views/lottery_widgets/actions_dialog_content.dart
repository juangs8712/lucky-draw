import 'package:flutter/material.dart';

import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/widgets/custom_buttom.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class ActionsDialogContent extends StatelessWidget {
  const ActionsDialogContent({
    super.key,
    required this.title,
    required this.text,
    required this.textButtonLeft,
    required this.textButtonRight,
    required this.styleTitle,
    this.style,
    this.onTapButtonLeft,
    this.onTapButtonRight,
  });

  final String title;
  final String text;
  final String textButtonLeft;
  final String textButtonRight;
  final TextStyle styleTitle;
  final TextStyle? style;
  final void Function()? onTapButtonLeft;    
  final void Function()? onTapButtonRight;
  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);

    return Center(
      child: SizedBox(
        width: 350,
        height: 260,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            decoration: _buildDecoration(),
            padding: const EdgeInsets.all( 15 ),

            child: Column(
              children: [

                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: styleTitle,
                ),

                const Spacer(),

                Text( 
                  text,
                  textAlign: TextAlign.center,
                  style: style ?? darkTS.h5.copyWith(fontSize: 15 ),
                ),
                
                const Spacer(),
            
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      
                      SizedBox(
                        width: 150,
                        child: CustomButtom(
                          label: textButtonLeft, 
                          bgColor: const Color(0xFFF0F0F0),
                          textColor: colorPalette.colorScheme?.secondaryContainer,
                          onPressed: onTapButtonLeft,
                        ),
                      ),

                      SizedBox(
                        width: 150,
                        child: CustomButtom(
                          label: textButtonRight, 
                          onPressed: onTapButtonRight,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10)
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~