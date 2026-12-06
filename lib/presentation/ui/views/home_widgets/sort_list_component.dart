
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';

import '../../../config/theme/app_theme.dart';


class SortListComponent extends StatelessWidget {
  const SortListComponent({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LotterySettingsCubit, LotterySettingsState>(
      builder: (context, state) {
        return SliverList(
          delegate: SliverChildBuilderDelegate(
            (BuildContext context, int index) {
              return Builder(
                builder: (innerContext) {
                  // final lotteryName = innerContext.select((FileController controller) => controller.lottery.lotteryName);
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal:15.0),
                      child: InkWell(
                        onTap: (){
                          // pagina de sorteo
                          context.push('/play-lottery');
                        },
                        child: Stack(
                          children: [
                            Container(
                              height:  90,
                              decoration: const BoxDecoration(
                                // borderRadius: BorderRadius.circular(20),
                                color: Color(0xFFF4F4F4),
                                // boxShadow: [
                                //   BoxShadow(
                                //     color: Colors.grey.withOpacity(0.5),
                                //     spreadRadius:  1,
                                //     blurRadius:  1,
                                //   ),
                                // ],                                 
                              ),
                              //margin: const EdgeInsets.all(5.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      children: [
                                        const SizedBox( width: 5 ),
                                        Image.asset(
                                          'assets/123.png',
                                          height: 20,
                                        ),
                                        // Icon(
                                        //   Icons.onetwothree_rounded,
                                        //   color: colorPalette.primaryColor,
                                        //   size: 30,
                                        // ),
                                        const SizedBox( width: 5 ),
                                        Text(
                                          'Rango de números',
                                          style: theme.textTheme.titleMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                    Container(
                                      padding: const EdgeInsets.only(left: 20),
                                      alignment: Alignment.bottomLeft,
                                      width: MediaQuery.of(context).size.width * 0.70,
                                      child: Text(
                                        'lotteryName',
                                        style: darkTS.h3,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.start,
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const Positioned(
                              right: 20,
                              top: 0,
                              bottom: 0,
                              child: Icon(
                                Icons.menu,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                  );
                }
              );
            },
            childCount: 1,
          ),
        );
      }
    );
  }
}