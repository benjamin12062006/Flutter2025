
import 'package:teslo_app_renovate/config/config.dart';
import 'package:teslo_app_renovate/features/auth/infrastructure/auth_infrastructure.dart';
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';

class ProductMapper {
  static jsonToEntity(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    price: double.parse(json['price'].toString()), // Asegurarse de que es un double
    description: json['description'],
    slug: json['slug'],
    stock: json['stock'],
    sizes: List<String>.from(json['sizes'].map((size) => size)), // Asegurarse de que es una lista de strings
    gender: json['gender'],
    tags: List<String>.from(json['tags'].map((tag) => tag)), // Asegurarse de que es una lista de strings
    images: List<String>.from(json['images'].map(
      (image)=> image.startsWith('http') 
        ? image
        : '${Environment.apiUrl}/files/product/$image'
      ) ?? []), 
    user: UserMapper.userJsonEntity(json['user']),
  );
}