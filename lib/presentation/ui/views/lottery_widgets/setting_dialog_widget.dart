import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:random_numbers/infrastructure/service/lottery_service.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';

import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/actions_dialog_content.dart';

import '../../widgets/custom_drop_down.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SettingDialogContent extends StatelessWidget {
  const SettingDialogContent({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final lotteryBloc = context.read<LotteryBloc>();
    final theme = Theme.of(context);

    /// Numero de columnas que se van a mostrar.
    final colsQuantity = {
      2: 'Dos',
      4: 'Cuatro',
    };
    if ( width > 600 ) {
      colsQuantity.addAll({
        6: 'Seis',
        8: 'Ocho',
      });
    }

    final durationOption = {
      0: 'Manualmente',
      1: 'Ahora',
      2: '2 segundos',
      4: '4 segundos',
    };

    return BlocBuilder<LotteryBloc, LotteryState>(builder: (context, state) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Container(
            width: 350,
            decoration: _buildDecoration(),
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 10),
                Text(
                  'Configuración',
                  style: darkTS.h4,
                ),
                Divider(
                  color: colorPalette.colorScheme?.primaryFixed,
                ),
                const SizedBox(height: 5),
                

                _MenuItem(
                  label: 'Duración de la animación',
                  action: CustomDropdown(
                    value: durationOption[state.selectedLottery!.duration] ?? '',
                    items: durationOption.entries
                      .map((e) => CustomDropdownItem(
                        value: e.key,
                        child: Text(
                          e.value,
                          style: const TextStyle(color: Colors.white),
                        ),
                        onTap: () {
                          final lottery = state.selectedLottery!.copyWith(duration: e.key);
                          lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                        },
                      )
                    ).toList(),
                  ),
                ),

                _MenuItem(
                  label: 'Número de elementos por fila',
                  action: CustomDropdown(
                    value: colsQuantity[state.selectedLottery!.numCols] ?? '',
                    items: colsQuantity.entries
                      .map((e) => CustomDropdownItem(
                        value: e.key,
                        child: Text(
                          e.value,
                          style: const TextStyle(color: Colors.white),
                        ),
                        onTap: () {
                          final lottery = state.selectedLottery!.copyWith(numCols: e.key);
                          lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                        },
                      )
                    ).toList(),
                  ),
                ),

                _MenuItemSwitch(
                    label: 'Efectos de sonido',
                    value: state.selectedLottery!.soundEffect,
                    onChanged: (value) {
                      final lottery =
                          state.selectedLottery!.copyWith(soundEffect: value);
                      lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                    }),
                _MenuItemSwitch(
                    label: 'Música',
                    value: state.selectedLottery!.music,
                    onChanged: (value) {
                      final lottery =
                          state.selectedLottery!.copyWith(music: value);
                      lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                    }
                  ),
                _MenuItemSwitch(
                    label: 'Aviso de extracción\nde premios',
                    value: state.selectedLottery!.withdrawal,
                    onChanged: (value) {
                      final lottery =
                          state.selectedLottery!.copyWith(withdrawal: value);
                      lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                    }),
                _MenuItemSwitch(
                    label: 'Aviso de reinicio de resultados',
                    value: state.selectedLottery!.restartResult,
                    onChanged: (value) {
                      final lottery =
                          state.selectedLottery!.copyWith(restartResult: value);
                      lotteryBloc.add(OnUpdateSelectedLottery(lottery));
                    }),

                _MenuItemDivider(
                  label: 'Configuración de la actividad de la lotería',
                  onTap: () async{
                    final lsCubit = context.read<LotterySettingsCubit>();
                    RouteConfig.pop();
                    await Future.delayed(const Duration( milliseconds: 300 ));
                    RouteConfig.pop();
                    await Future.delayed(const Duration( milliseconds: 300 ));
                    lsCubit.onEditLottery( state.selectedLottery! );
                    RouteConfig.push( '/lottery-settings' );
                  }
                ),

                if ( !Platform.isAndroid )
                  _MenuItemDivider(
                    label: 'Exportar resultados de la lotería (PDF)',
                    onTap: () {}
                  ),
                _MenuItemDivider(
                  label: 'Eliminar actividad de la lotería',
                  labelColor: theme.primaryColor,
                  onTap: _onTapRemoveLottery,
                ),
                _MenuItemDivider(
                    label: 'Volver a la página de la lotería',
                    onTap: () => context.pop()),
              ],
            ),
          ),
        ),
      );
    });
  }

  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
      color: Colors.white, borderRadius: BorderRadius.circular(10));
  // -----------------------------------------------------
  void _onTapRemoveLottery()async{
    final context = RouteConfig.context;
    final theme = Theme.of(context);
    final lotteryBloc = context.read<LotteryBloc>();
    
    RouteConfig.pop();
    
    final confirmDelete = await showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: ActionsDialogContent(
            title: 'Aviso', 
            text: '¿Desea eliminar esta lotería?\nEsta acción no se puede deshacer', 
            style: darkTS.h5, 
            styleTitle: theme.textTheme.titleLarge!, 
            textButtonLeft: 'Cancelar', 
            textButtonRight: 'Eliminar',
            onTapButtonLeft: () => context.pop(false),
            onTapButtonRight: () => context.pop(true),
          )
        );
      },
    );

    if ( confirmDelete ?? false ) {
      RouteConfig.pop();
      await LotteryService().delete( lotteryBloc.state.selectedLottery!.id );
      lotteryBloc.add( OnReadAllLottery() );
    }
  }
  // -----------------------------------------------------
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _MenuItem extends StatelessWidget {
  /// Crea un MenuItem con un action tipo text
  const _MenuItem({
    required this.label,
    required this.action,
  });

  final String label;
  final Widget action;
  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context)
        .textTheme
        .titleMedium
        ?.copyWith(color: Colors.black, fontWeight: FontWeight.w700);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Row(
        children: [
          Expanded(
              child: Text(
            label,
            style: style,
          )),
          action,
        ],
      ),
    );
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _MenuItemSwitch extends StatelessWidget {
  /// Crea un MenuItem con un action tipo Switch.
  const _MenuItemSwitch({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool value;
  final void Function(bool value)? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.titleMedium
        ?.copyWith(color: Colors.black, fontWeight: FontWeight.w700);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
              child: Text(
            label,
            style: style,
          )),
          CupertinoSwitch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: theme.primaryColor,
          ),
        ],
      ),
    );
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _MenuItemDivider extends StatelessWidget {
  /// Crea un MenuItem donde el action es el label del widget
  const _MenuItemDivider(
      {required this.label, required this.onTap, this.labelColor});

  final String label;
  final void Function()? onTap;
  final Color? labelColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.titleMedium?.copyWith(
        color: labelColor ?? Colors.black, fontWeight: FontWeight.w700);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      alignment: Alignment.center,
      decoration: _buildDecoration(),
      child: Text(
        label,
        style: style,
      ),
    ).withFadeOutOnTap(onTap: onTap);
  }

  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => const BoxDecoration(
      border: Border(top: BorderSide(color: Colors.black12)));
  // -----------------------------------------------------
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
