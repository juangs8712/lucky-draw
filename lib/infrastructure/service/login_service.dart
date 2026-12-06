
import 'package:random_numbers/domain/repositories/login_repository.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/base_url_source.dart';
import 'package:random_numbers/infrastructure/data/repositories_impl/login/login_vps_etecsa.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
final class LoginService implements LoginRepository{
  @override
  final String base;

  // -----------------------------------------------------
  LoginService() : base = baseVpsEtecsa;

  // -----------------------------------------------------
  @override
  Future<String> login(String user, String password) async{
    return await LoginVpsEtecsa().login(user, password);
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~