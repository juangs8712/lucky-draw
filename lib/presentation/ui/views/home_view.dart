import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/ui/shared/side_menu_widget.dart';
import 'package:random_numbers/presentation/ui/views/home_widgets/home_appbar.dart';
import 'package:random_numbers/presentation/ui/views/home_widgets/lottery_tile_widget.dart';
import 'package:random_numbers/presentation/ui/views/home_widgets/pick_category_widget.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _HomeViewState extends State<HomeView> {
  final _controller = ScrollController();
  double expandedHeight = 60;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      if (_controller.offset < -100) {
        setState(() => expandedHeight = 110);
      }
    });
  }

  // -----------------------------------------------------
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          BlocBuilder<LotteryBloc, LotteryState>(
            builder: (context, state) {
              return CustomScrollView(
                physics: const BouncingScrollPhysics(),
                controller: _controller,
                slivers: [
                  HomeAppbar(
                    height: expandedHeight,
                  ),
              
                  if( state.lotteryItems.isEmpty )...[
                    SliverFillRemaining(
                      hasScrollBody: false,
                      fillOverscroll: true,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 100),
                          child: Text(
                            'No hay sorteos disponibles',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                      ),
                    ),
              
                    const SliverToBoxAdapter(
                      child: SizedBox(height: 70),
                    ),
                  ],
              
                  // listado de sorteos
                  if( state.lotteryItems.isNotEmpty )...[
                    const SliverToBoxAdapter(
                      child: SizedBox(height: 20),
                    ),
                   
                    SliverGrid.builder(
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
                          onTap: () {
                            final lotteryBloc = context.read<LotteryBloc>();
                            lotteryBloc.add(OnReadVpsWinners());
                            lotteryBloc.add(OnChangeSelectedLottey(lottery.id));
                            
                            context.push('/play-lottery');
                          },
                        );
                      },
                    ),
                  ],

                  if( state.lotteryItems.isNotEmpty && expandedHeight == 60 )...[
                    SliverFillRemaining(
                      child: Container(
                        color: Colors.transparent,
                      ),
                    ),
                  ],
                ],
              );
            },
          ),

          // menu
          const SideMenuWidget()
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _onPressed,
        child: const Icon(
          Icons.add_outlined,
          color: Colors.white,
          size: 35,
          weight: 10,
        ),
      ),
    );
  }

  // -----------------------------------------------------
  /// Respuesta al evento onPressed del *[ FloatingActionButton ]*.
  void _onPressed() {
    final context = RouteConfig.context;
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(scale: animation, child: const PickCategory());
      },
    );
  }
  // -----------------------------------------------------
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
