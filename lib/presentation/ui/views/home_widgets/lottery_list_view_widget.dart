import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/ui/views/home_widgets/lottery_tile_widget.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryListViewWidget extends StatelessWidget {
  const LotteryListViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocBuilder<LotteryBloc, LotteryState>(
      builder: ( context, state) {
        if ( state.lotteryItems.isEmpty ) {
          return Center(
            child: Text(
              'No hay sorteos disponibles',
              style: theme.textTheme.titleLarge,
            ),
          );
        } else {
          return GridView.builder(
            padding: const EdgeInsets.all( 15 ),
            gridDelegate: 
            const SliverGridDelegateWithMaxCrossAxisExtent(
              mainAxisExtent: 100,
              maxCrossAxisExtent: 550,
              mainAxisSpacing: 30,
              crossAxisSpacing: 40,
            ),
            itemCount: state.lotteryItems.length,
            itemBuilder: (context, index) {
                final lottery = state.lotteryItems[index];
                return InkWell(
                  child: LotteryTileWidget(lottery: lottery),
                  onTap: (){
                    context.read<LotteryBloc>().add(
                      OnChangeSelectedLottey(lottery.id)
                    );
                    context.push( '/play-lottery' );
                  },
                );
            },
            );
        }
      },
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~