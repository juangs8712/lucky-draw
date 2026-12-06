import 'dart:io';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';
import 'package:random_numbers/presentation/ui/animations/zoom_out_on_tap/zoom_out_on_tap.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SidebarContent extends StatelessWidget {
  const SidebarContent({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 250,
      decoration: _buildDecoration( theme ),
      height: double.maxFinite,
      margin: const EdgeInsets.only( top: 10, left: 15 ),
      child: Column(
        children: [
          const SizedBox( height: 20,),
      
          Padding(
            padding: const EdgeInsets.all(10),
            child: Image.asset(
              'assets/logo.png',
              width: 130,
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric( horizontal: 15 ),
            child: Divider( color: Colors.white, thickness: 2,),
          ),

          if ( !Platform.isAndroid ) ...[
            _MenuItem(
              label: 'Eliminar anuncios',
              onPressed: (){
                context.push('/remove-ads');
              }
            ),
        
            _MenuItem(
              label: 'Desbloquear diseño',
              onPressed: (){
                context.push('/unlock-design-themes');
              }
            ),
        
            _MenuItem(
              label: 'Informar un problema',
              onPressed: (){}
            ),
        
            _MenuItem(
              label: 'Dar una valoración',
              onPressed: (){}
            ),
        
            _MenuItem(
              label: 'Sitio web del desarrollador',
              onPressed: (){}
            ),
          ],
          const Spacer(),

          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( 
                'Versión: 2.11.0 (5149)',
                style: extraLightTS.h5,
              ),
              Text( 
                '©2023 Shrimp Studio. All rights reserved.',
                style: extraLightTS.h6.copyWith( 
                  // fontWeight: FontWeight.w600, 
                  fontSize: 8
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration( ThemeData theme ) => BoxDecoration(
    color: theme.primaryColor,
    borderRadius: BorderRadius.circular(10)
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _MenuItem extends StatelessWidget {
  const _MenuItem({
    required this.label,
    required this.onPressed
  });

  final String label;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.headlineMedium
      ?.copyWith( fontWeight: FontWeight.w800, );
    
    return Padding(
      padding: const EdgeInsets.symmetric( vertical: 0 ),
      child: Container(
        width: double.infinity,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric( vertical: 15 ),
        child: Text( label, style: style, )
          .withZoomOutInOnTap( onTap: onPressed )
          .withFadeOutOnTap(),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
