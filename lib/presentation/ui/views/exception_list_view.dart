import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:random_numbers/presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';
import 'package:random_numbers/presentation/config/theme/app_theme.dart';
import 'package:random_numbers/presentation/ui/animations/fade_out_on_tap/fade_out_on_tap.dart';
import 'package:random_numbers/presentation/ui/widgets/label_text.dart';

import '../widgets/custom_search_bar.dart';

const int _animationDuration = 300;
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// *<h3>[ ExceptionListView ]</h3>*
///
/// En este widget es en el cual se configura y se crea un nuevo sorteo.
///
class ExceptionListView extends StatefulWidget {
  const ExceptionListView({super.key});

  @override
  State<ExceptionListView> createState() => _ExceptionListViewState();
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _ExceptionListViewState extends State<ExceptionListView>
    with SingleTickerProviderStateMixin {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  // controles para las animaciones de la barra de busqueda
  double size = 100;
  late AnimationController _animationCtrl;
  late Animation<double> _opacity;
  late Animation<double> _moveLeft;

  // variable para controlar la visibilidad del ícono de borrado
  bool _showClearIcon = false;

  // -----------------------------------------------------
  @override
  void initState() {
    super.initState();

    _animationCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: _animationDuration));

    _opacity = Tween(begin: 1.0, end: 0.0).animate(CurvedAnimation(
        parent: _animationCtrl,
        curve: const Interval(0, 0.25, curve: Curves.easeOut)));

    _moveLeft = Tween(begin: 0.0, end: 90.0).animate(
        CurvedAnimation(parent: _animationCtrl, curve: Curves.easeOut));

    _searchFocusNode.addListener(() {
      if (_searchFocusNode.hasFocus) {
        setState(()=> size = 50 );
        _animationCtrl.forward();
      } else {
        setState(()=> size = 100 );
        _animationCtrl.reverse();
      }
    });
  }

  // -----------------------------------------------------
  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _animationCtrl.dispose();
    super.dispose();
  }

  // -----------------------------------------------------
  void _handleTap() {
    // cerrar el teclado y desenfocar el TextFormField
    _searchFocusNode.unfocus();
  }

  // -----------------------------------------------------
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return GestureDetector(
      onTap: _handleTap,
      child: BlocBuilder<LotterySettingsCubit, LotterySettingsState>(
        builder: (context, state) {
          // obtener la cantidad de elementos a mostrar en la lista
          final length = state.maxRange - state.minRange + 1;

          // Filtrar los elementos.
          // Si el cuadro de busqueda esta vacio muestra todos los elementos
          List<int> elements = List.generate(
            length,
            (index) => index + state.minRange,
          ).where((element) {
            return _searchController.text.isEmpty
                ? true
                : element.toString().contains(_searchController.text);
          }).toList();

          return Scaffold(
            backgroundColor: colorPalette.neutral,
            body: SafeArea(
              child: Column(
                children: [
                  AnimatedContainer(
                    height: _searchFocusNode.hasFocus
                      ? 55 : 100,
                    duration: const Duration( milliseconds: _animationDuration ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // header of the view
                        if( !_searchFocusNode.hasFocus )
                          AnimatedBuilder(
                            animation: _animationCtrl,
                            builder: (context, child) {
                              return Opacity(
                                  opacity: _opacity.value,
                                  child: const _HeaderTopLine());
                            },
                          ),
                    
                        Expanded(
                          child: AnimatedBuilder(
                            animation: _animationCtrl,
                            builder: (context, child) {
                              return Stack(
                                children: [
                                  
                                  AnimatedBuilder(
                                    animation: _animationCtrl,
                                    builder: (context, animation){
                                      return Positioned(
                                        left: 0,
                                        child: SizedBox(
                                          width: width - _moveLeft.value,
                                          child: CustomSearchBar(
                                            backgroundColor: colorPalette.neutral,
                                            searchController: _searchController,
                                            searchFocusNode: _searchFocusNode,
                                            showClearIcon: _showClearIcon,
                                            onSearchChanged: (value) {
                                              setState(()=> _showClearIcon = value.isNotEmpty );
                                            },
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                  
                                            
                                  // boton de cancelar que aparece al hacer click en el cuadro de busqueda
                                  if( _searchFocusNode.hasFocus )
                                    Positioned(
                                      right: -90,
                                      child: Transform.translate(
                                        offset: Offset( -_moveLeft.value -10, 0),
                                        child: Container(
                                          padding: const EdgeInsets.only(right: 10, top: 10),
                                          height: 48,
                                          child: Text(
                                            'Cancelar',
                                            style: extraLightTS.h5,
                                          )).withFadeOutOnTap(onTap: () {
                                            _animationCtrl.reverse();
                                            _searchFocusNode.unfocus();
                                          }
                                        ),
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
              
                  Expanded(
                      child: Container(
                    decoration: _buildDecoration(),
                    child: Column(
                      children: [
                        LabelText(
                          'Por favor, seleccione los elementos que desea excluir de este evento.',
                          padding: const EdgeInsets.symmetric(
                              vertical: 15, horizontal: 15),
                          style: darkTS.h5,
                        ),
                        const SizedBox(
                          height: 10,
                        ),
              
                        // mostrar el listado de elementos
                        Expanded(
                          child: GridView(
                            padding: const EdgeInsets.symmetric(horizontal: 15),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisExtent: 40,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                            children: elements
                                .map((item) => _ExceptionItem(
                                      item: item,
                                      exclude: state.exception.contains(item),
                                    ))
                                .toList(),
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  ))
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // -----------------------------------------------------
  /// BoxDecoration with borderRadius only on top and netral color.
  BoxDecoration _buildDecoration() => const BoxDecoration(
      color: Color(0xFFF4F4F4),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10),
        topRight: Radius.circular(10),
      ));
  // -----------------------------------------------------
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _HeaderTopLine extends StatelessWidget {
  const _HeaderTopLine();

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.headlineMedium;
    final actionLabelText = Text('Restablecer', style: style);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(
          width: 10,
        ),

        // close button
        IconButton(
          icon: const Icon(
            Icons.close,
            color: Colors.white,
            size: 28,
          ),
          onPressed: () => context.pop(),
        ),

        // View title
        Expanded(
            child: Text(
          'Lista de excepciones',
          textAlign: TextAlign.center,
          style: style,
        )),

        // Top right Action
        Container(
                alignment: Alignment.center, height: 48, child: actionLabelText)
            .withFadeOutOnTap(
                onTap: () => context
                    .read<LotterySettingsCubit>()
                    .onChangedExceptionList([])),
        const SizedBox(
          width: 10,
        ),
      ],
    );
  }
}

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class _ExceptionItem extends StatelessWidget {
  const _ExceptionItem({
    required this.item,
    this.exclude = false,
  });

  final int item;
  final bool exclude;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: Container(
        height: 20,
        alignment: Alignment.center,
        decoration: _buildDecoration(exclude),
        child: Text(
          item.toString(),
          style: darkTS.h5.copyWith(fontSize: 15, fontWeight: FontWeight.w900),
        ),
      ),
      onTap: () =>
          context.read<LotterySettingsCubit>().onChangedExceptionItem(item),
    );
  }

  // -----------------------------------------------------
  BoxDecoration _buildDecoration(bool exclude) => BoxDecoration(
        color: exclude ? Colors.transparent : Colors.white,
        borderRadius: BorderRadius.circular(5),
      );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
