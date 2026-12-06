// import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:random_numbers/presentation/blocs/lottery_settings_cubit/lottery_settings_cubit.dart';
import 'package:random_numbers/presentation/ui/widgets/custom_buttom.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class PickCategory extends StatelessWidget {
  const PickCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FittedBox(
                child: Text(
                  'Seleccionar categoría de sorteo',
                  style: TextStyle( 
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700
                  ),
                ),
              ),
              const SizedBox( height: 10,),
              
              Container(
                width: double.infinity,
                height: 300,
                decoration: _buildDecoration(),
                padding: const EdgeInsets.all( 8 ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    
                    SizedBox(
                      width: double.infinity,
                      child: CustomButtom(
                        label: 'Rango de números', 
                        onPressed: (){
                          context.pop();
                          context.read<LotterySettingsCubit>().onRestartState();
                          context.push('/lottery-settings');
                        },
                      ),
                    ),
          
                    // if( ! Platform.isAndroid )...[
                      SizedBox(
                        width: double.infinity,
                        child: CustomButtom(
                          label: 'Texto', 
                          onPressed: (){},
                        ),
                      ),
            
                      SizedBox(
                        width: double.infinity,
                        child: CustomButtom(
                          label: 'Múltiples premios: Números', 
                          onPressed: (){},
                        ),
                      ),
            
                      SizedBox(
                        width: double.infinity,
                        child: CustomButtom(
                          label: 'Múltiples premios: Texto', 
                          onPressed: (){},
                        ),
                      ),
                    // ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10)
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~