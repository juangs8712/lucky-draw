
import 'package:random_numbers/domain/entities/lottery.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/// <h3> Mixin [ LotteryAvailableValues ] </h3>
/// 
/// Este mixin implementa la función [ getLotteryAvailableValues ]
/// la cual recibe un objeto tipo [ Lottery ] y devuelve un listado 
/// de enteros entre lottery.minRange y lottery.maxRange de los cuales
/// se excluyen los valores en lottery.exceptions y los que ya hayan salidos
/// en caso de ser necesario.
/// 
mixin LotteryAvailableValues{
/// <h3> [ getLotteryAvailableValues ] </h3>
/// Recibe un objeto tipo [ Lottery ] y devuelve un listado 
/// de enteros entre lottery.minRange y lottery.maxRange de los cuales
/// se excluyen los valores en lottery.exceptions y los que ya hayan salidos
/// en caso de ser necesario.
/// 
  List<int> getLotteryAvailableValues( Lottery lottery ){
    int length = lottery.maxRange - lottery.minRange + 1;
    final availableValues = List<int>.generate(length, (index) => index + lottery.minRange );

    // obtener el listado de numeros que se van a excluir de los ganadores.
    final List<int> exceptions = List.from( lottery.exceptions );
    if ( !lottery.allowDuplicateWinner ) {
      exceptions.addAll( lottery.winners );
    }
    availableValues.removeWhere((element) => exceptions.contains(element));

    return availableValues;
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~