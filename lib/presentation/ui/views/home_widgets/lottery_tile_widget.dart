import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:random_numbers/domain/repositories/lottery_repository.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryTileWidget extends StatelessWidget {
  const LotteryTileWidget({
    super.key,
    required this.lottery,
  });

  final Lottery lottery;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sorted = lottery.winners.length;

    return Container(
      decoration: _buildDecoration(),
      margin: const EdgeInsets.symmetric( horizontal: 15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox( width: 5 ),
                  Image.asset(
                    'assets/123.png',
                    height: 20,
                  ),
                  const SizedBox( width: 5 ),
                Text(
                  'Rango de números',
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox( width: 10,),

                if ( lottery.allowDuplicateWinner )
                  Icon( CupertinoIcons.arrow_2_circlepath_circle_fill, color: theme.primaryColor,),
                
                const Spacer(),

                Text(
                  'Sorteados '
                  '$sorted/'
                  '${ lottery.winnerCount }',
                  style: lightTS.h6,
                ),
              ],
            ),
          ),
            Container(
              padding: const EdgeInsets.only(left: 20),
              alignment: Alignment.bottomLeft,
              width: MediaQuery.of(context).size.width * 0.80,
              child: Text(
                lottery.name,
                style: darkTS.h3,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.start,
              ),
            ),
        ],
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular( 20 ),
    boxShadow: const [
      BoxShadow( color: Colors.black26, blurRadius: 5 )
    ]
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~