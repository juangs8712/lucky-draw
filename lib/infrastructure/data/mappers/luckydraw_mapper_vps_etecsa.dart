
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LuckyDrawMapperVpsEtecsa{
  // -----------------------------------------------------
  static List<int> getNumbers( Map<String, dynamic> body ){
    final List<Map<String, dynamic>> data = body['data'].cast<Map<String, dynamic>>();

    final numbers = data.map(
        ( value  ) => int.parse(value['numero']!) 
      ).toList();
    return numbers;
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~