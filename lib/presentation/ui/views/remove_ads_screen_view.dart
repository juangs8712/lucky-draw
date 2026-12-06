import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/menu/menu_bloc.dart';
import '../../config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ RemoveAdsScreen ]</h3>*
///
/// En este widget es en el cual se eliminan los anuncios
///
class RemoveAdsScreen extends StatefulWidget {
  const RemoveAdsScreen({super.key});

  @override
  RemoveAdsScreenState createState() => RemoveAdsScreenState();
}

  @override
class RemoveAdsScreenState extends State<RemoveAdsScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  late MenuBloc menuBloc;

  @override
  void initState() {
    super.initState();
    menuBloc = context.read<MenuBloc>();
    menuBloc.add(CloseMenuEvent());
    _controller = AnimationController( // para animación del cancelled icon
      vsync: this,
      duration: const Duration(seconds:  1),
    )..repeat(reverse: true);
    _animation = Tween<double>(begin:  0.3, end:  1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eliminar anuncios'),
        titleTextStyle: Theme.of(context).textTheme.headlineMedium,
        centerTitle: true,
        backgroundColor: theme.primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white, size:  28, ),
          onPressed: () => context.pop(),  
        ),
    ),
      body: Center(
        child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                // Texto AD
                Stack(
                  children: [
                    Positioned(
                      top: 0,
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Image.asset(
                          'assets/ad_text.png',
                          width: 180,
                        ),
                      ),
                    ),
          
                    // Animación del cancelled icon
                    AnimatedBuilder(
                      animation: _animation,
                      builder: (BuildContext context, Widget? child) {
                        return Opacity(
                          opacity: _animation.value,
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(
                              'assets/cancelled.png',
                              width:  180,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                
                const SizedBox(height: 50),
    
                // long text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Text('Cuando compre este artículo, no solo no se mostrarán anuncios en la página de la actividad de la lotería, sino que también permitirá que el desarrollador pobre tome una taza de café caliente y delicioso.',
                    textAlign: TextAlign.center,
                    style: darkTS.h4,
                    maxLines: 6,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
          
                const SizedBox(height: 45),
                
                ElevatedButton(
                  onPressed: (){}, 
                  style: ButtonStyle(
                    maximumSize: WidgetStateProperty.all<Size>(const Size(double.infinity, double.infinity)),
                    minimumSize: WidgetStateProperty.all<Size>(const Size(220,  55)),
                    backgroundColor: WidgetStateProperty.all<Color>(colorPalette.primaryColor),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    )
                  ),
                  child: Text( 
                   'Comprar \$0.99',
                    style: theme.textTheme.headlineLarge,
                  )
                ),
                      
                // Divider
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: SizedBox(
                    width:  220,
                    child: Divider(
                      color: colorPalette.neutral.withValues( alpha: 0.7)
                    ),
                  ),
                ),
                
                ElevatedButton(
                  onPressed: (){}, 
                  style: ButtonStyle(
                    maximumSize: WidgetStateProperty.all<Size>(const Size(double.infinity, double.infinity)),
                    minimumSize: WidgetStateProperty.all<Size>(const Size(220,  55)),
                    backgroundColor: WidgetStateProperty.all<Color>(colorPalette.neutral.withValues( alpha: 0.6)),
                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8)
                      )
                    )
                  ),
                  child: Text( 
                   'Restaurar compra',
                    style: theme.textTheme.headlineLarge,
                  )
                ),
              ],
            ),
          ),
      ),
    ); 
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
