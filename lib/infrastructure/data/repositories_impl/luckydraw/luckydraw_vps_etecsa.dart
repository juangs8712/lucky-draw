
import 'dart:convert';
import 'dart:developer';

import 'package:random_numbers/domain/repositories/luckydraw_repository.dart';
import 'package:random_numbers/infrastructure/data/mappers/luckydraw_mapper_vps_etecsa.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/base_url_source.dart';
import 'package:random_numbers/infrastructure/service/http_service.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LuckyDrawVpsEtecsa implements LuckyDrawRepository{
  // -----------------------------------------------------
  @override
  Future<List<int>> readWinNumbers() async {
    try {
      final resp = await HttpService.read(baseVpsEtecsa, '/api/luckydraw/getNumbers' );

      final  body = jsonDecode( resp.body );
      if ( resp.statusCode == 200 ) {
        return LuckyDrawMapperVpsEtecsa
          .getNumbers(body);
      }
      throw body['message'];
    } catch (e) {
      log( e.toString(), name: 'LuckyDrawVpsEtecsa.readWinNumbers' );
      throw e.toString();
    }
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~