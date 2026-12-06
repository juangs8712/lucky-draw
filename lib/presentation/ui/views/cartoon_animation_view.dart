import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:audioplayers/audioplayers.dart' as ap;
import 'package:video_player/video_player.dart';

import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/ui/animations/animations.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CartoonAnimationView extends StatefulWidget {
  const CartoonAnimationView({
    super.key,
    required this.duration,
    required this.soundEffect,
  });

  final int duration;
  final bool soundEffect;
  @override
  State<CartoonAnimationView> createState() => _CartoonAnimationViewState();
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _CartoonAnimationViewState extends State<CartoonAnimationView> {
  late VideoPlayerController _controller;
  late ap.AudioPlayer _audioPlayer;
  // late AudioSession audioSession;
  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.asset(
      'assets/animation.mp4',
      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true)
    )
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized,
        // even before the play button has been pressed.
        setState(() {});
      });

    _controller.setLooping( true );
    // _controller.play();

    _audioPlayer = ap.AudioPlayer();
  }
  // -----------------------------------------------------
  @override
  void dispose() {
    try {
      _controller.dispose();
      _audioPlayer.stop();
      _audioPlayer.dispose();
    } catch (e) {
      log( e.toString() );      
    }
    super.dispose();
  }

// -----------------------------------------------------

  @override
  Widget build(BuildContext context) {

    WidgetsBinding.instance.addPostFrameCallback((_) async {
     _controller.play();
     log('playing animation');

      if ( widget.soundEffect ) {
          try {
            _audioPlayer.play(ap.AssetSource('audio-I.mp3'));
          } catch (e) {
            log( e.toString() );        
          }
        }
    });

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        _controller.pause();
      },
      child: Material(
        color: Colors.transparent,
        child: Stack(
          children: [

            // Area para mostrar el video de la animacion
            Center(
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  margin: const EdgeInsets.all( 15 ),
                  decoration: _buildDecoration(),
                  clipBehavior: Clip.hardEdge,
                  child: _controller.value.isInitialized
                    ? AspectRatio(
                        aspectRatio: _controller.value.aspectRatio,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            return Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                VideoPlayer(_controller),
                              ],
                            );
                          },
                        ),
                      )
                    : Container(),
                ),
              ),
            ),

            const SizedBox.expand()
              .withUnanimatedTap(
                onTap: (){
                  if ( widget.duration == 0 ) {
                    RouteConfig.pop();
                  }
                }
              ),
          ],
        ),
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
    borderRadius: BorderRadius.circular(20)
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~