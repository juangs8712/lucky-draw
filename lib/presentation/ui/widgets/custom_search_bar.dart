import 'package:flutter/material.dart';

import 'package:flutter/cupertino.dart';
import 'package:random_numbers/presentation/ui/inputs/custom_inputs_decorations.dart';
import '../../config/theme/app_theme.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CustomSearchBar extends StatelessWidget {
  final TextEditingController searchController;
  final FocusNode searchFocusNode;
  final bool showClearIcon;
  final Function(String) onSearchChanged;
  final Color backgroundColor;

  const CustomSearchBar({super.key, 
    required this.searchController,
    required this.searchFocusNode,
    required this.showClearIcon,
    required this.onSearchChanged,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: backgroundColor,
      height:  52,
      child: Padding(
        padding: const EdgeInsets.only(left:  15, right:  15, bottom:  12),
        child: TextFormField(
          controller: searchController,
          focusNode: searchFocusNode,
          autofocus: false,
          style: extraLightTS.h5.copyWith(fontWeight: FontWeight.w600),
          decoration: CustomInputDecorations.roundInputDecoration(
            hint: 'Buscar',
            fillColor: const Color(0xFF454753).withValues( alpha: 0.2),
            prefix: const Padding(
              padding: EdgeInsets.symmetric(horizontal:  10),
              child: Icon(
                Icons.search,
                color: Colors.white,
              ),
            ),
            suffix: showClearIcon
                ? IconButton(
                    onPressed: () {
                      searchController.clear();
                      onSearchChanged('');
                    },
                    icon: Icon(
                      CupertinoIcons.clear_circled_solid,
                      color: Colors.white.withValues( alpha: 0.7),
                      size:  20,
                    ),
                  ) : null,
          ),
          onChanged: onSearchChanged,
        ),
      ),
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~