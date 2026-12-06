import 'package:flutter/material.dart';

import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/widgets/custom_buttom.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HelpDialogContent extends StatelessWidget {
  const HelpDialogContent({
    super.key,
    required this.help,
  });

  final String help;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 285,
        height: 220,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            decoration: _buildDecoration(),
            padding: const EdgeInsets.all( 15 ),

            child: Column(
              children: [
                const SizedBox( height: 15, ),

                Text( 
                  help,
                  textAlign: TextAlign.center,
                  style: darkTS.h5.copyWith(fontSize: 15 ),
                ),
                const Spacer(),
            
                SizedBox(
                  width: double.infinity,
                  child: CustomButtom(
                    label: 'Confirmar', 
                    onPressed: ()=> RouteConfig.pop(),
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