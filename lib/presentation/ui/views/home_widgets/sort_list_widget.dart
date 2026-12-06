import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
import 'package:random_numbers/presentation/ui/views/template_view.dart';
// import 'package:random_numbers/presentation/ui/views/home_widgets/sort_list_component.dart';

// import '../../../../controllers/file_controller.dart';
import '../../../config/theme/app_theme.dart';
import '../../widgets/label_text.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ SortListLottery ]</h3>*
///
/// En este widget es en el cual se pueden ordenar los sorteos
///
class SortListLottery extends StatelessWidget {
  const SortListLottery({super.key});

  @override
  Widget build(BuildContext context) {
    // final theme = Theme.of(context);
    // int lotteryId = context.watch<FileController>().lottery.id;

    return TemplateView(
      title: 'Ordenar la lista',
      actionLabel: 'Guardar',
      onPressedAction: (){},
      content: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabelText(
              'Mantén pulsado y arrastra para ajustar orden.',
              padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 15 ),
              style: darkTS.h5,
            ),

            // lotteryId == 0 // se muestran sorteos en caso de id != 0
            //   ? Expanded(
            //     child: Column(
            //       mainAxisAlignment: MainAxisAlignment.center,
            //       children: [
            //         Center(
            //           child: Text(
            //               'No hay sorteos disponibles',
            //               style: theme.textTheme.titleLarge,
            //             ),
            //         ),
            //       ],
            //     ),
            //   )
            //   :
            // // mostrar el listado de elementos
            // Expanded(
            //   child: CustomScrollView(
            //     physics: const BouncingScrollPhysics(),
            //     slivers: [
            //       SortListComponent(theme: theme),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~