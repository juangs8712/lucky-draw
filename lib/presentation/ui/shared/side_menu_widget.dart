import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/presentation/blocs/menu/menu_bloc.dart';
import 'package:random_numbers/presentation/ui/shared/sidebar_content.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// SideMenuWidget crea el splash y muestra y oculta el menu lateral
/// que se muestra en el [ HomeView ].
/// 
/// El contenido del menú se define en otra vista.
class SideMenuWidget extends StatelessWidget {

  /// SideMenuWidget crea el splash y muestra y oculta el menu lateral
  /// que se muestra en el [ HomeView ].
  /// 
  /// El contenido del menú se define en otra vista.
  const SideMenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    
    return BlocBuilder<MenuBloc, MenuState>(
      builder: ( context, state) { 
        return AnimatedBuilder(
          animation: state.menuController,
          builder: (context, _) => Stack(
            children: <Widget>[
              if (state.isOpen)
                Opacity(
                  opacity: state.opacity.value,
                  child: GestureDetector(
                    onTap: () =>
                        context.read<MenuBloc>().add(CloseMenuEvent()),
                    child: Container(
                      width: double.maxFinite,
                      height: double.maxFinite,
                      color: Colors.white60,
                    ),
                  ),
                ),

              // animacion para mostrar el menu
              Transform.translate(
                offset: Offset(state.movement.value, 0),
                child: const SafeArea(
                  child: SidebarContent(),
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~