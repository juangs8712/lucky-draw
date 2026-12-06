import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';

import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/footer_buttons_widget.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/lottery_appbar_widget.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/winners_widget.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ LotteryView ]</h3>*
///
/// En este widget es en el cual se efectúa el sorteo
///

class LotteryView extends StatelessWidget {
  const LotteryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LotteryBloc, LotteryState>(
      builder: (context, state) {

        return Scaffold(
          backgroundColor: colorPalette.primaryColor,
          body: const SafeArea(
            bottom: false,
            child: Column(
              children: [
                // Appbar de la pagina
                LotteryAppbarWidget(),

                // listado de widgets donde se muestran los numeros ganadores
                Expanded( child: WinnersWidget(), ),

                // Botones en el footer de la vista
                FooterButtonsWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
