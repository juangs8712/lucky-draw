import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/unanimated_tap/unanimated_tap.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/actions_dialog_content.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class WinnersWidget extends StatelessWidget {
  const WinnersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LotteryBloc, LotteryState>(
      builder: (context, state) {
        final winners = state.selectedLottery?.winners ?? [];
        final winnerLength = winners.length;

        return Container(
          decoration: _buildDecoration(),
          padding: const EdgeInsets.all(12.0),
          child: GridView.builder(
            itemCount: state.selectedLottery?.winnerCount ?? 0,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: state.selectedLottery?.numCols ?? 1,
              crossAxisSpacing: 1,
              mainAxisSpacing: 0,
              mainAxisExtent: 80
            ),
            itemBuilder: ( context, index ) {
              final isWinner = index < winnerLength;
              return _WinnerDetailWidget(
                index: index + 1,
                winner: isWinner
                  ? winners[index]
                  : null,
              ).withUnanimatedTap(
                onTap: isWinner 
                  ? ()=> _onWinnerTap(winners[index], index)
                  : null
              );
            },
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  void _onWinnerTap( int winner, int index, ){
    final context = RouteConfig.context;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(
          scale: animation,
          child: ActionsDialogContent(
            textButtonLeft: 'Cancelar',
            textButtonRight: 'Re-sorteo',
            title: '',
            text: winner.toString(),
            styleTitle: const TextStyle(),
            style: darkTS.h1.copyWith(fontSize: 60, fontFamily: 'Kodchasan'),
            onTapButtonLeft: ()=> context.pop(),
            onTapButtonRight: () {
              context.pop();
              context.read<LotteryBloc>().add(OnReRaffle(index));
            },
          )
        );
      },
    );
  }
  // -----------------------------------------------------
  /// BoxDecoration with borderRadius only on top and netral color.
  BoxDecoration _buildDecoration() => const BoxDecoration(
    color: Color(0xFFF4F4F4),
    borderRadius: BorderRadius.only(
      topLeft: Radius.circular(10),
      topRight: Radius.circular(10),
    )
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _WinnerDetailWidget extends StatelessWidget {
  const _WinnerDetailWidget({
    required this.index,
    this.winner,
  });

  final int index;
  final int? winner;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 80,
      decoration: _buildDecoration(theme),
      margin: const EdgeInsets.all(5.0),
      child: Stack(
        children: [
          Positioned(
            left: 4,
            top: 2,
            child: Text(
              index.toString(),
              style: TextStyle( color: colorPalette.colorScheme?.secondaryFixed, fontSize: 12 ),
            ),
          ),
          Center(
            child: winner == null
              ? Icon(
                  Icons.question_mark_rounded,
                  color: colorPalette.colorScheme?.secondaryFixed
                )
              : Text( 
                winner.toString(),
                style: theme
                  .textTheme.headlineLarge
                  ?.copyWith( 
                    color: Colors.black,
                    fontWeight: FontWeight.w800
                  ),
              ),
          ),
        ],
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration(ThemeData theme) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(6),
      color: winner == null
        ? Color(0xFFECECEC)
        : theme.primaryColorLight,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~