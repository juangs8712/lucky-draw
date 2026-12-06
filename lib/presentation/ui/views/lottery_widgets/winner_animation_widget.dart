
import 'dart:developer';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class WinnerAnimationWidget extends StatefulWidget {
  const WinnerAnimationWidget({
    super.key,
    required this.winner,
    required this.soundEffect,
  });

  final int winner;
  final bool soundEffect;
  @override
  State<WinnerAnimationWidget> createState() => _WinnerAnimationWidgetState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _WinnerAnimationWidgetState extends State<WinnerAnimationWidget> with SingleTickerProviderStateMixin {
  late AudioPlayer? _audioPlayer;
  late final AnimationController _animation;
  late Animation<double> _scale;
  late Animation<double> _confetiOut;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _audioPlayer = AudioPlayer();

    _animation = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2500));
    
    
    _scale = Tween(begin: 0.0, end: 1.15)
        .animate(CurvedAnimation( 
          parent: _animation, 
          curve: const Interval(0.0, 0.15, curve: Curves.easeOut)
        ));

    _confetiOut = Tween(begin: 1.0, end: 0.0)
        .animate(CurvedAnimation( 
          parent: _animation, 
          curve: const Interval(0.80, 1.0, curve: Curves.easeOut)
        ));

    _animation.addListener(() {
      if ( _animation.isCompleted ) {
        RouteConfig.pop();
      }
    });
    
    // despues de una breve demora se reproduce el audio
    if ( widget.soundEffect ) {
      Future.delayed( 
        const Duration( milliseconds: 250 ),
        (){
          try {
            _audioPlayer?.play(AssetSource('audio-II.mp3'));
          } catch (e) {
            log( e.toString() );
          }
        }
      );
    }
    
    _animation.forward();
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    try {
      _animation.dispose();
      // _audioPlayer?.stop();
      // _audioPlayer?.dispose();
    } catch (e) {
      log( e.toString() );
    }
    super.dispose();
  }
  // -----------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: Stack(
            children: [
              Center(
                // Container de fondo blanco
                child: Container(
                  margin: const EdgeInsets.all( 15 ),
                  decoration: BoxDecoration( 
                    borderRadius: BorderRadius.circular(15), 
                    color: Colors.white,
                  ),
                ),
              ),

              // Confeti y numero ganador en el centro de la pantalla
              ScaleTransition(
                scale: _scale,
                child: Stack(
                  children: [
                    FadeTransition(
                      opacity: _confetiOut,
                      child: Image.asset(
                        'assets/confeti.png',
                      ),
                    ),
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric( horizontal: 50 ),
                        child: FittedBox(
                          child: Text( 
                            widget.winner.toString(),
                            style: TextStyle(
                              color: colorPalette.primaryColor,
                              fontSize: 120,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'FernandoTwo'
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
