import 'package:teslo_app_renovate/features/auth/domain/auth_domain.dart';

// DataSource para la autenticación (Dominio)
abstract class AuthDatasource {

  Future<User> login( String email, String password);
  Future<User> register( String email, String password, String name);
  Future<User> checkAuthStatus( String token );

}