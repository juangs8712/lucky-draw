
import 'dart:io';

import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/unanimated_tap/unanimated_tap.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/actions_dialog_content.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/rounded_button.dart';
import 'package:random_numbers/presentation/ui/widgets/announcement_widget.dart';
import 'package:random_numbers/presentation/ui/widgets/custom_buttom.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class FooterButtonsWidget extends StatelessWidget {
  const FooterButtonsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Container(
      color: const Color(0xFFF4F4F4),
      padding: const EdgeInsets.only( bottom:  10 ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
            
                // sort everything button
                // Boton central para realizar los sorteos.
                RoundedButton(
                  text: 'Todo',
                  textColor: theme.primaryColor,
                  bgColor: theme.primaryColorLight,
                  onTap: _onTapSortAll,
                ),
            
                // Boton central para realizar los sorteos.
                RoundedButton(
                  text: 'Sorteo',
                  textColor: Colors.white,
                  bgColor: theme.primaryColor,
                  fontSize: 19,
                  size: 125,
                  onTap: _onTapSort,
                ),
            
                // restore all button
                RoundedButton(
                  text: 'Restablecer',
                  textColor: Colors.black,
                  bgColor: colorPalette.colorScheme!.primaryContainer,
                  onTap: _onTapRestoreAll,
                ),
              ],
            ),

            if ( !Platform.isAndroid )
              const AnnouncementWidget(),
          ],
        ),
        ),
    );
  }
  // -----------------------------------------------------
  void _onTapSortAll(){
    final context = RouteConfig.context;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: ( context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: ActionsDialogContent(
            textButtonLeft: 'Cancelar',
            textButtonRight: 'Seleccionar todo',
            styleTitle: darkTS.h4,
            title: 'Mensaje',
            text: '¿Desea seleccionar todos los premios a la vez?',
            style: darkTS.h5,
            onTapButtonLeft: ()=> context.pop(),
            onTapButtonRight: (){
              context.pop();
              context.read<LotteryBloc>().add(
                OnRaffleAll()
              );
            },
          ),
        );
      }, 
    );
  }
  // -----------------------------------------------------
  void _onTapSort(){
    final context = RouteConfig.context;
    final lotteryBloc = context.read<LotteryBloc>(); 
    final winnerCount = lotteryBloc.state.selectedLottery!.winnerCount;

    if ( winnerCount == lotteryBloc.state.selectedLottery!.winners.length ) {
      showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: ( context, animation, secondaryAnimation ) {
        return Material(
          color: Colors.transparent,
          child: Stack(
            children: [
             const SizedBox.expand().withUnanimatedTap(
                onTap: () => context.pop(),
              ),
              Center(
                child: ScaleTransition(
                  scale: animation,
                  child: Container(
                    width: 340,
                    height: 250,
                    padding: const EdgeInsets.all(20),
                    clipBehavior: Clip.hardEdge,
                    decoration: _buildDecoration(),
                    child: Column(
                      children: [
                        Text( 'Mensaje', style: darkTS.h4, ),
                        const SizedBox(height: 20,),

                        Expanded(
                          child: Text(
                            'Se ha alcanzado la cantidad máxima de selecciones o no hay elementos disponibles para seleccionar',
                            style: darkTS.h5,
                          )
                        ),

                        Padding(
                          padding: const EdgeInsets.all( 10),
                          child: CustomButtom(
                            label: 'Aceptar',
                            onPressed: ()=>context.pop()
                          ),
                        )
                      ],
                    )),
                ),
              ),
            ],
          ),
        );
      }, 
    );
    }


    lotteryBloc.add( OnRaffle() ); 
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10)
  );
  // -----------------------------------------------------
  void _onTapRestoreAll(){
    final context = RouteConfig.context;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      pageBuilder: ( context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: ActionsDialogContent(
            textButtonLeft: 'Cancelar',
            textButtonRight: 'Restablecer',
            styleTitle: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent
            ),
            title: 'Aviso',
            text: '¿Desea restablecer los resultados de la lotería?\n Esta acción no se puede deshacer',
            style: darkTS.h5,
            onTapButtonLeft: ()=> context.pop(),
            onTapButtonRight: () {
              context.pop();
              context.read<LotteryBloc>().add(OnRestoreAll());
            },
          ),
        );
      }, 
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~