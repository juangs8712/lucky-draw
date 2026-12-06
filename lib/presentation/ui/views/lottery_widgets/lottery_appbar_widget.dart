import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/lottery/lottery_bloc.dart';
import 'package:random_numbers/presentation/config/router/route_config.dart';
import 'package:random_numbers/presentation/ui/views/lottery_widgets/setting_dialog_widget.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LotteryAppbarWidget extends StatelessWidget {
  const LotteryAppbarWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.headlineMedium;

    return BlocBuilder<LotteryBloc, LotteryState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.only( top: 10 ),
          child: Row(
            children: [
              const SizedBox(width: 10),
          
              // close button
              IconButton(
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => context.pop(),
              ),
          
              // sound
              IconButton(
                icon: const Icon(
                  CupertinoIcons.music_note_list,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () {
                  // Debe abrirse la gestión de audio
                  context.push('/audio-management');
                },
              ),
          
              // View title
              Expanded(
                  child: Text(
                  state.selectedLottery?.name ?? '',
                  textAlign: TextAlign.center,
                  style: style,
                )
              ),
          
              // Top right Action (settings button)
              SizedBox(
                height: 48,
                child: IconButton(
                  icon: Image.asset('assets/icons/settings.png'),
                  onPressed: _onPressed
                ),
              ),
              const SizedBox(
                width: 10,
              ),
            ],
          ),
        );
      },
    );
  }

  // -----------------------------------------------------
  void _onPressed() {
    final context = RouteConfig.context;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: '',
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, animation, secondaryAnimation) {
        return ScaleTransition(
            scale: animation, child: const SettingDialogContent());
      },
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~