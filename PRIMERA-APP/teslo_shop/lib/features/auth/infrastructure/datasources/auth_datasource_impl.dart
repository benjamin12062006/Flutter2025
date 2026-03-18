import 'package:dio/dio.dart';
import 'package:teslo_app_renovate/config/config.dart';
import 'package:teslo_app_renovate/features/auth/domain/auth_domain.dart';
import 'package:teslo_app_renovate/features/auth/infrastructure/errors/auth_errors.dart';
import 'package:teslo_app_renovate/features/auth/infrastructure/mappers/user_mapper.dart';

class AuthDatasourceImpl extends AuthDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.apiUrl, // URL base de la API
    )
  );



  @override
  Future<User> checkAuthStatus(String token) async{
    try {
      final response = await dio.get('/auth/check-status',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token'
          }
        ));

        final user = UserMapper.userJsonEntity(response.data);
        return user;    
    }on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw CustomError('Token no válido o expirado');
      }
      throw Exception();
    } catch (e) {
      throw Exception();
    }    
  }


  @override
  Future<User> login(String email, String password) async{
    try {
      final resp = await dio.post('/auth/login', data: {
        'email':email,
        'password':password
      });
      print(resp.data);

      final user = UserMapper.userJsonEntity(resp.data);
      return user;

    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw CustomError(e.response?.data['message'] ?? 'Error de autenticación');
      }
      if (e.type == DioExceptionType.connectionTimeout) {
        throw CustomError(e.response?.data['message'] ?? 'Error de conexión, intente nuevamente');
      }
      throw Exception();
    } catch (e) {
      throw Exception(); 
    }
  }

  @override
  Future<User> register(String email, String password, String name) {
    throw UnimplementedError();
  }

}