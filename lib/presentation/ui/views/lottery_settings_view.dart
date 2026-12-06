import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';

import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/views/lottery_settings_widgets/help_dialog_content.dart';
import 'package:random_numbers/presentation/ui/widgets/label_text.dart';

import 'template_view.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ LotterySettingsView ]</h3>*
/// 
/// En este widget es en el cual se configura y se crea un nuevo sorteo.
/// 
class LotterySettingsView extends StatelessWidget {
  const LotterySettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final lsCubit = context.read<LotterySettingsCubit>();

      return BlocBuilder<LotterySettingsCubit, LotterySettingsState>(
        builder: (context, state) {
          // definir el valor valor maximo de los numeros ganadores
          final minRange = state.minRange;
          final maxRange = state.maxRange;
          int maxWinnerValue = maxRange - minRange - state.exception.length + 1;
          if ( maxWinnerValue < 1) maxWinnerValue = 1;
          final winnerCountHint = '1 - $maxWinnerValue';
          
          // estilo de texto para cuando hay algun campo con un valor incorrecto
          final wrongTextStyle = primaryTS.h5.copyWith(
            decoration: TextDecoration.lineThrough,
            decorationColor: colorPalette.primaryColor,
          );

          return TemplateView(
            title: 'Configuración del sorteo',
            actionLabel: 'Guardar',

            content: SingleChildScrollView(
              padding: const EdgeInsets.all( 15 ),
              physics: const BouncingScrollPhysics(),
              
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const LabelText( 'Tema del evento', ),
                  TextFormField(
                    initialValue: state.name,
                    style: darkTS.h5,
                    decoration: _buildInputDecoration('Por favor, elige un nombre para este sorteo'),
                    onChanged: (value) => lsCubit.onChangedName( value ),
                  ),
                  const SizedBox( height: 20, ),
                    
                  const LabelText(
                    'Rango de números',
                    help: 'Puede establecer un "rango numérico"  aquí y el sistema '
                          'seleccionará un número aleatorio dentro de este rango',
                    ),
                  Row(
                    children: [
                      // rango minimo.
                      Expanded(
                        child: TextFormField(
                          initialValue: state.minRange.toString(),
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: _buildInputDecoration('Valor mínimo'),
                          style: darkTS.h5,
                          onChanged: (value) {
                            final minRange = int.tryParse( value );
                            if ( minRange != null ) {
                              lsCubit.onChangedMinRange(minRange);
                            }
                          },
                        )
                      ),
                      const RangeSeparator(),
                    
                      // rango maximo
                      Expanded(
                        child: TextFormField(
                          initialValue: state.maxRange.toString(),
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          decoration: _buildInputDecoration('Valor máximo'),
                          style: maxRange < minRange 
                            ? wrongTextStyle
                            : darkTS.h5,
                          onChanged: (value) {
                            final maxRange = int.tryParse( value );
                            if ( maxRange != null ) {
                              lsCubit.onChangedMaxRange(maxRange);
                            }
                          },
                        )
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 25,
                  ),
                    
                  const LabelText(
                    'Lista de excepciones',
                    help: 'Cuando un elemento está en la "Lista de excepciones", no se seleccionará',
                  ),
              
                  // lista de excepciones
                  TextButton(
                    style: _buildButtonStyle,
                    onPressed: ()=> RouteConfig.push('/lottery-settings/exception-list'),
                    child: Row(
                      children: [
                        Text(
                          '${state.exception.length} elementos filtrados',
                          style: darkTS.h5,
                        ),
                        const Spacer(),
                        const Icon(Icons.chevron_right, color: Colors.black,),
                      ],
                    )
                  ),
                  const SizedBox( height: 20, ),
                    
                  // Esta columna anidada es para centrar los widgets,
                  // a diferencia de la columna superior
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const SizedBox( width: double.infinity, ),
              
                      // tema de diseño
                      const LabelText(
                        'Tema de diseño',
                        help:
                            'Elija un color que le guste como tema de la interfaz '
                            'de esta actividad de sorteo',
                      ),
                      SizedBox(
                        width: 180,
                        child: TextButton(
                          onPressed: _onSetupTheme,
                          style: _buildButtonStyle,
                          child: Row(
                            children: [
                              Expanded(
                                child: Container(
                                  // width: 90,
                                  height: 25,
                                  margin: const EdgeInsets.symmetric( horizontal: 5 ),
                                  color: colorPalette.primaryColor,
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: Colors.black,)
                            ],
                          )
                        ),
                      ),
                      const SizedBox( height: 20, ),
              
                      // permitir a un numero ganar multiples veces.
                      const SizedBox(
                        width: 300,
                        child: LabelText(
                          '¿Permitir la selección de un mismo ganador varias veces?',
                          help: 'Aquí puede configurar si los elementos se pueden seleccionar varias veces o no',
                        ),
                      ),
                      Container(
                        width: 180,
                        clipBehavior: Clip.hardEdge,
                        decoration: _buildDecoration(),
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            LabelText(
                              state.allowDuplicateWinner
                              ? 'Permitir'
                              : 'Prohibir',
                              style: darkTS.h5,
                            ),
                            const Spacer(),
                          
                            CupertinoSwitch(
                              value: state.allowDuplicateWinner,
                              activeTrackColor: colorPalette.primaryColor,
                              onChanged: (value) {
                                context.read<LotterySettingsCubit>()
                                  .onChangedAllowDuplicateWinner(value);
                              }
                            )
                          ],
                        ),
                      ),
                      const SizedBox( height: 20, ),
              
                      // Cantidad de ganadores.
                      const LabelText(
                        'Cantidad de ganadores',
                        help: '"Cantidad de sorteos" se refiere a la cantidad total '
                              'de selecciones que se pueden hacer en esta actividad '
                              'de sorteo',
                      ),
                      SizedBox(
                        width: 180,
                        child: TextFormField(
                          initialValue: state.winnerCount.toString(),
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          style: _isValidWinnerCount(state, maxWinnerValue)
                            ? darkTS.h5
                            : wrongTextStyle,
                          decoration: _buildInputDecoration(winnerCountHint),
                          onChanged: (value) {
                            final winnerCount = int.tryParse( value );
                            if ( winnerCount != null ) {
                              lsCubit.onChangedWinnerCount( winnerCount );
                            }
                          },
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),
       
            onPressedAction: !state.canSave 
              ? null 
              : () async{
                  RouteConfig.pop();
                  final lotteryBloc = RouteConfig.context.read<LotteryBloc>();
                  final lottery = await lsCubit.onSaveLottery();

                  // Actualizar el listado de sorteos.
                  lotteryBloc.add( OnReadAllLottery( id: lottery.id ));
                  await Future.delayed(const Duration(milliseconds: 300));
                  RouteConfig.push('/play-lottery');
                  lotteryBloc.add( OnReadVpsWinners() );
                }
        );
      }
    );
  }
  // -----------------------------------------------------
  void _onSetupTheme() {
    final context = RouteConfig.context;
    showGeneralDialog(
      context: context, 
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration( milliseconds: 250 ),
      pageBuilder: ( context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: HelpDialogContent(help: 'Esta sección se encuentra en mantenimiento y no está disponible en estos momentos.')
        );
      }, 
      
    );
  }
  // -----------------------------------------------------
  bool _isValidWinnerCount( LotterySettingsState state, int maxWinnerValue){
    if ( state.allowDuplicateWinner ) {
      return true;
    }

    return ( state.winnerCount > 0 && state.winnerCount <= maxWinnerValue );
  }
  // -----------------------------------------------------
  InputDecoration _buildInputDecoration(String hintText) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: lightTS.h5
    );
  }
  // -----------------------------------------------------
  /// BoxDcoration with borderRadius in all corner and white color.
  BoxDecoration _buildDecoration() => BoxDecoration(
    color: Colors.white, borderRadius: BorderRadius.circular(10)
  );
  // -----------------------------------------------------
  ButtonStyle get _buildButtonStyle => TextButton.styleFrom(
      backgroundColor: Colors.white,
      foregroundColor: Colors.grey.withValues( alpha: 0.5),
      animationDuration: const Duration(milliseconds: 10),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(10),
      ));
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// Crea una línea con un with de 15 para separar los TextFormField
/// del rango de números.
class RangeSeparator extends StatelessWidget {
  /// Crea una línea con un with de 15 para separar los TextFormField
  /// del rango de números.
  const RangeSeparator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: SizedBox(
        width: 15,
        child: Divider(
          thickness: 2,
          color: colorPalette.colorScheme?.tertiaryContainer,
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~