import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ DesingTheme ]</h3>*
///
/// En este widget es en el cual se selecciona el color del tema de la aplicación
///
class DesingTheme extends StatelessWidget {
  const DesingTheme({super.key});

  static const List<Color> customColors = [
    Color(0xFFFFFFFF),
    Color(0xFFFE3E6B),
    Color(0xFFF94D06),
    Color(0xFFFFBB68),
    Color(0xFFD3507A),
    Color(0xFFBF7782),
    Color(0xFF894C5E),
    Color(0xFF1BBC9B),
    Color(0xFF009744),
    Color(0xFF4B9B68),
    Color(0xFFF9CA24),
    Color(0xFFF39C11),
    Color(0xFF1F9589),
    Color(0xFF41C0B5),
    Color(0xFF27BDCB),
    Color(0xFF3598DB),
    Color(0xFF6667AA),
    Color(0xFF8D44AD),
    Color(0xFF5C5A67),
    Color(0xFF434247),
    Color(0xFFABB1BD),
  ];

  // ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tema de diseño'),
        titleTextStyle: theme.textTheme.headlineMedium,
        centerTitle: true,
        backgroundColor: theme.primaryColor,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white, size: 28),
          onPressed: () => context.pop(),  
        ),
        actions: [
          TextButton(
            onPressed: (){}, 
            child: const Text(
              'Guardar',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
              ),
            ),
          )
        ],
      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox( height: 30 ),
            Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Text('Por favor, elija un color como tema de la interfaz de esta actividad de sorteo.',
                textAlign: TextAlign.center,
                style: darkTS.h4,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * 0.5),
                  child: GridView.builder(
                    shrinkWrap: true,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount:  4,
                      crossAxisSpacing:  1,
                      mainAxisSpacing:  1,
                    ),
                    itemCount:  21,
                    itemBuilder: (context, index) {
                      Widget icon = const SizedBox.shrink();
                      if (index ==  0) {
                        icon = const Icon(
                          Icons.add_rounded,
                          color: Colors.black,
                          size:  40,
                        );
                      } else if (index ==  1) {
                        icon = const Icon(
                          Icons.check_rounded,
                          color: Colors.white,
                          size:  40,
                        );
                      }
                      return Container(
                        height:  80,
                        width:  80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: DesingTheme.customColors[index % DesingTheme.customColors.length],
                        ),
                        margin: const EdgeInsets.all(5.0),
                        child: Center(
                          child: icon,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
