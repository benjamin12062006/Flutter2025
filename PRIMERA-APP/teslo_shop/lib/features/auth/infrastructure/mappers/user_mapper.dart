

import 'package:teslo_app_renovate/features/auth/domain/auth_domain.dart';

class UserMapper {

  static User userJsonEntity( Map<String, dynamic> json) => User(
    id: json['id'],
    email: json['email'],
    fullName: json['fullName'],
    roles: List<String>.from(json['roles'].map((role)=> role)), // Convierte a List<String>
    token: json['token'] ?? '', // Si no viene el token, asigna cadena vacía
  );
}