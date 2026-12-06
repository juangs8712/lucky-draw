
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:random_numbers/presentation/blocs/announcement/announcement_cubit.dart';

// import 'package:url_launcher/url_launcher.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementWidget extends StatelessWidget {
  const AnnouncementWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      lazy: false,
      create: (context) => AnnouncementCubit(),
      child: Builder(builder: (context) {
        return BlocConsumer<AnnouncementCubit, AnnouncementState>(
          // listener
          listenWhen: (_, current) => current.status == FormStatus.empty,
          listener: (context, state) {
            if ( state.status == FormStatus.empty ) {
              context.read<AnnouncementCubit>().onUpdateData(
                const [
                  AnnouncementIOS(imagePath: 'assets/promos/1.jpeg',),
                  AnnouncementIOS(imagePath: 'assets/promos/2.jpeg',),
                  AnnouncementIOS(imagePath: 'assets/promos/3.jpeg',),
                  AnnouncementIOS(imagePath: 'assets/promos/4.jpeg',),
                  AnnouncementIOS(imagePath: 'assets/promos/5.jpeg',),
                ],
                const ['', '']
              );
            }
          },

          builder: (context, state) => 
            SizedBox(
              width: double.infinity,
              height: 80,
              child: state.selectedWidget == null
                ? null
                : const Row(
                  children: [
                    SizedBox( width: 5,),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: AnnouncementBody()
                      ),
                    ),
                  ],
                )
            ),
        );
      }),
    );
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementBody extends StatefulWidget {
  const AnnouncementBody({super.key});

  @override
  State<AnnouncementBody> createState() => _AnnouncementBodyState();
}

class _AnnouncementBodyState extends State<AnnouncementBody>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller;
  late final Animation<Offset> animation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    animation = Tween<Offset>(begin: const Offset(10.0, 0.0), end: Offset.zero)
        .animate(controller);
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AnnouncementCubit, AnnouncementState>(
      listenWhen: (previous, current) => previous.index != current.index,
      listener: (context, state) {
        controller.reset();
        controller.forward();
      },
      builder: (context, state) {
        return SlideTransition(
          position: animation,
          child: state.selectedWidget != null 
            ? state.selectedWidget!
            : const SizedBox(),
        );
      },
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementIOS extends StatelessWidget {
  const AnnouncementIOS({
    super.key,
    required this.imagePath
  });

  final String imagePath;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only( bottom: 5, right: 5 ),
      child: Image.asset(
        imagePath,
        width: double.infinity,
        fit: BoxFit.fill,
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class AnnouncementAndroid extends StatelessWidget {
  const AnnouncementAndroid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.only( bottom: 5, right: 10, left: 20 ),
          child: Image.asset('assets/roulette.png'),
        ),

        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kings Transmission Specialists
              // 19150 W Little York Rd, Katy, TX 77449
              Text( 
                'Roulette Numbers Random',
                style: TextStyle( fontSize: 20 ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
