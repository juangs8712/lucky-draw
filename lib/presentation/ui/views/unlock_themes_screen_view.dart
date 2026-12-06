import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/menu/menu_bloc.dart';

import '../../config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ UnlockThemeScreen ]</h3>*
///
/// En este widget es en el cual se desbloquean los temas de la aplicación
///

class UnlockThemeScreen extends StatefulWidget {
  const UnlockThemeScreen({super.key});

  @override
  UnlockThemeScreenState createState() => UnlockThemeScreenState();
}

class UnlockThemeScreenState extends State<UnlockThemeScreen>
    with SingleTickerProviderStateMixin {
  @override
  void initState() {
    menuBloc = context.read<MenuBloc>()..add(CloseMenuEvent());
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds:  450),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          Timer(const Duration(seconds:  3), () {
            _controller.reverse();
            Timer(const Duration(seconds:  3), () {
              _controller.forward();
            });
          });
      }
    });
    Timer(const Duration(seconds:  3), () {
      _controller.forward();
    });
    _animation = Tween<double>(
      begin:  0,
      end:  1,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.decelerate,
      ),
    );
    super.initState();
  }
  late AnimationController _controller;
  late Animation<double> _animation;
  late MenuBloc menuBloc;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Desbloquear temas de diseño'),
        titleTextStyle: Theme.of(context).textTheme.headlineMedium,
        centerTitle: true,
        backgroundColor: theme.primaryColor,
        leading: IconButton(
          icon: const Icon(
            Icons.close,
            color: Colors.white,
            size: 28,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: AnimatedBuilder(
                  animation: _animation,
                  builder: (BuildContext context, Widget? child) {
                    final rotation = _animation.value * pi * 2;
                    return Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, 0.006)
                        ..rotateY(rotation),
                      child: child,
                    );
                  },
                  child: Image.asset(
                    'assets/paleta_pintura.png',
                    width: 180,
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Long text
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  'Cuando compre este artículo, puede seleccionar cualquier color incorporado o personalizar uno nuevo como tema de diseño para la actividad de la lotería.',
                  textAlign: TextAlign.center,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: darkTS.h4,
                ),
              ),

              const SizedBox(height: 45),

              ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                      maximumSize:
                          WidgetStateProperty.all<Size>(const Size(double.infinity, double.infinity)),
                      minimumSize: WidgetStateProperty.all<Size>(const Size(220, 55)),
                      backgroundColor: WidgetStateProperty.all<Color>(colorPalette.primaryColor),
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))),
                  child: Text(
                    'Comprar \$2.99',
                    style: theme.textTheme.headlineLarge,
                  )),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: SizedBox(
                  width: 220,
                  child: Divider(color: colorPalette.neutral.withValues( alpha: 0.7)),
                ),
              ),

              ElevatedButton(
                  onPressed: () {},
                  style: ButtonStyle(
                      maximumSize:
                          WidgetStateProperty.all<Size>(const Size(double.infinity, double.infinity)),
                      minimumSize: WidgetStateProperty.all<Size>(const Size(220, 55)),
                      backgroundColor: WidgetStateProperty.all<Color>(colorPalette.neutral.withValues( alpha:0.6)),
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                          RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))),
                  child: Text(
                    'Restaurar compra',
                    style: theme.textTheme.headlineLarge,
                  )),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~