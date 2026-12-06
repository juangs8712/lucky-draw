import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';
import 'package:random_numbers/presentation/ui/widgets/custom_buttom.dart';

class AudioManagement extends StatelessWidget {
  const AudioManagement({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              Container(
                color: theme.primaryColor,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5, right: 5, top: 5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [

                            // close button
                            IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Colors.white,
                                size: 28,
                              ),
                              onPressed: () => context.pop(),
                            ),

                            // Titulo de la ventana
                            Expanded(
                              child: Text(
                                'Gestión de audio',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.headlineMedium,
                              ),
                            ),

                            // icono de download
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              child: Image.asset(
                                'assets/icons/download.png',
                                width: 35,
                                height: 35,
                              ),
                            ).withFadeOutOnTap(
                              onTap: _onPressed
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Stack(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    height: 35,
                    decoration: BoxDecoration(
                      color: colorPalette.colorScheme?.primaryContainer,
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                    ),
                  ),
                  Positioned(
                    left: 2,
                    top: 2,
                    width: MediaQuery.of(context).size.width * 0.4,
                    height: 31,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            'Efectos de Sonido',
                            style: darkTS.h5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 3,
                    top: 2,
                    width: MediaQuery.of(context).size.width * 0.4,
                    height: 31,
                    child: Container(
                      decoration: BoxDecoration(
                          color: colorPalette.colorScheme?.primaryContainer,
                          borderRadius: const BorderRadius.only(
                            topRight: Radius.circular(5),
                            bottomRight: Radius.circular(5),
                          )),
                      child: Center(
                        child: Text(
                          'Música',
                          style: darkTS.h5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Container(
                height: 60,
                width: MediaQuery.of(context).size.width,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Predeterminado',
                        style: darkTS.h4,
                      ),
                      const Spacer(),
                      Text(
                        String.fromCharCode(
                            CupertinoIcons.check_mark.codePoint),
                        style: TextStyle(
                          fontFamily: CupertinoIcons.check_mark.fontFamily,
                          package: CupertinoIcons.check_mark.fontPackage,
                          fontSize: 20,
                          color: theme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  // -----------------------------------------------------
  void _onPressed() {
    final context = RouteConfig.context;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(scale: animation, child: const PickCategory());
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class PickCategory extends StatelessWidget {
  const PickCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 300,
        height: 350,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FittedBox(
                child: Text(
                  'Importar efectos de sonido',
                  style: TextStyle( 
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700
                  ),
                ),
              ),
              const SizedBox( height: 10,),
              
              Container(
                width: double.infinity,
                height: 300,
                decoration: _buildDecoration(),
                padding: const EdgeInsets.all( 15 ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Spacer(),
                    Text(
                      '• Soporte para todos los formatos de audio',
                      style: darkTS.h5,
                    ),
                    const SizedBox( height: 25,),

                    Text(
                      '• La duración de audio recomendada es de 2 a 5 segundos',
                      style: darkTS.h5,
                    ),
                    const SizedBox( height: 20,),
          
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: CustomButtom(
                        label: 'Importar', 
                        onPressed: ()=>context.pop(),
                      ),
                    ),
                  ],
                ),
              ),
            ],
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
