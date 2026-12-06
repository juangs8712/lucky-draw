import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/blocs/menu/menu_bloc.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';
import 'package:random_numbers/presentation/ui/animations/unanimated_tap/unanimated_tap.dart';
import 'package:random_numbers/presentation/ui/inputs/custom_inputs_decorations.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class HomeAppbar extends StatefulWidget {
  const HomeAppbar({
    super.key,
    required this.height,
  });

  final double height;


  @override
  State<HomeAppbar> createState() => _HomeAppbarState();
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _HomeAppbarState extends State<HomeAppbar> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;
  bool _showClearIcon = false;
  bool _hasFocus = false;
  // late double expandedHeight;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = TextEditingController();
    _focusNode = FocusNode();

    // expandedHeight = widget.height;

    _focusNode.addListener(() {
      _hasFocus = _focusNode.hasFocus;
      setState((){});
    });
  }

  // -----------------------------------------------------
  @override
  void dispose() {
    _focusNode.dispose();
    _controller.dispose();
    super.dispose();
  }

  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LotteryBloc, LotteryState>(
      builder: (context, state) {
        return SliverAppBar(
          pinned: true,
          surfaceTintColor: colorPalette.primaryColor,
          title: _hasFocus ? null : const _CustomAppBar(),
          expandedHeight: _hasFocus ? 60 : widget.height,
          flexibleSpace: FlexibleSpaceBar(
            expandedTitleScale: 1.0,
            titlePadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            title: SizedBox(
              height: 42,
              width: double.infinity,
              child: widget.height == 60
                ? const SizedBox()
                : Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _controller,
                        focusNode: _focusNode,
                        style: extraLightTS.h4
                            .copyWith(fontWeight: FontWeight.w500),
                        decoration: _buildInputDecoration(),
                        onChanged: _onChange,
                      ),
                    ),

                    if( _hasFocus )
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          'Cancelar',
                          style: extraLightTS.h5,
                        ),
                      ).withUnanimatedTap(
                        onTap: _onTapCancel
                      )
                    ],
                  )
                ),
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  void _onTapCancel(){
    _controller.clear();
    _focusNode.unfocus();
    _showClearIcon = false;
    _onChange('');
    setState((){});
  }
  // -----------------------------------------------------
  void _onChange( String value ){
    final lotteryBloc = context.read<LotteryBloc>();
    if (value.trim().isEmpty) {
      lotteryBloc.add(OnReadAllLottery());
    } else {
      lotteryBloc.add(OnReadAllLottery(filter: value));
    }
    setState(() => _showClearIcon = value.isNotEmpty );
  }
  // -----------------------------------------------------
  InputDecoration _buildInputDecoration() =>
      CustomInputDecorations.roundInputDecoration(
        hint: 'Buscar',
        fillColor: const Color(0xFFE38C92).withValues( alpha: 0.2),
        prefix: Icon(
          Icons.search,
          color: Colors.white.withValues( alpha: 0.5),
        ),
        suffix: !_showClearIcon
          ? null
          : Icon( Icons.cancel, size: 20, color: Colors.white.withValues( alpha: 0.5), )
              .withUnanimatedTap( onTap: (){
                _controller.clear();
                _showClearIcon = false;
                _onChange('');
                setState((){});
              } )
          ,
      );
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

/// Widget del AppBar superior
class _CustomAppBar extends StatelessWidget {
  /// Widget del AppBar superior
  const _CustomAppBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      color: theme.primaryColor,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(
                  CupertinoIcons.sidebar_left,
                  weight: 2.0,
                ),
                onPressed: () {
                  context.read<MenuBloc>().add(OpenMenuEvent());
                },
              ),
              Expanded(
                child: Text(
                  'Lista de sorteos',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineLarge,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: const SizedBox(
                  width: 40,
                  height: 30,
                  // color: Colors.black,
                  child: Stack(
                    children: [
                      Icon(
                        CupertinoIcons.resize_v,
                        color: Colors.white,
                      ),
                      Positioned(
                        left: 17,
                        child: Icon(CupertinoIcons.text_justifyleft,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ).withFadeOutOnTap(onTap: () {}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~