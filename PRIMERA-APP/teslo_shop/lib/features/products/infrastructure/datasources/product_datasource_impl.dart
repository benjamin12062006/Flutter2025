

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:teslo_app_renovate/config/constants/environment.dart';
import 'package:teslo_app_renovate/features/products/infrastructure/errors/product_errors.dart';
import 'package:teslo_app_renovate/features/products/infrastructure/mappers/product_mapper.dart';

import '../../domain/products_domain.dart';

class ProductDatasourceImpl implements ProductDatasource {

  late final Dio dio;
  final String accesToken;

  ProductDatasourceImpl({
    required this.accesToken

  }) : dio = Dio(
    BaseOptions(
      baseUrl: Environment.apiUrl,
      headers: {
        'Authorization': 'Bearer $accesToken'
      }
    )
  );

  Future<String> _uploadFile(String path) async {
    try {
      final fileName = path.split('/').last; // 
      final FormData data = FormData.fromMap({
        'file': MultipartFile.fromFileSync(path, filename: fileName)
      });

      final respose = await dio.post('/files/product', data: data);

      return respose.data['image'];

    } catch (e) {
      throw Exception();
    }
  }


  Future<List<String>> _uploadPhotos(List<String> phtos) async {
    final photosToupload = phtos.where((element)=> element.contains('/')).toList();
    final photosToIgnore = phtos.where((element)=> !element.contains('/')).toList();

    final List<Future<String>> uploadJob = photosToupload.map(_uploadFile).toList(); // e => uploadFile(e)
    final newImages = await Future.wait(uploadJob);

    return[...photosToIgnore,...newImages];

  }

  @override
  Future<Product> createUpdateProductsByTerm(Map<String, dynamic> product) async {
    try {
      final String? productId = product['id'];
      final String method= (productId == null) ? 'POST' : 'PATCH';
      final String url = (productId == null) ? '/products' : '/products/$productId';

      product.remove('id');
      product['images'] = await _uploadPhotos(product['images']);

      final response = await dio.request(
        url,
        data: product,
        options: Options(method: method)
      );

      final productResponse = ProductMapper.jsonToEntity(response.data);
      return productResponse;

    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<Product?> getProductById(String id) async {
    try {
      final response = await dio.get('/products/$id');
      final product = ProductMapper.jsonToEntity(response.data);
      return product;
    } on DioException catch(e){
      if ( e.response!.statusCode == 404) throw ProductNotFoundError();
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<List<Product>> getProductsByPage({int limit = 10, int offset = 0}) async{
    final response = await dio.get<List>('/products', queryParameters: {
      'limit': limit,
      'offset': offset
    });
    final List<Product> products = [];

    for (final product in response.data ?? []){
      products.add(ProductMapper.jsonToEntity(product));
    }
    return products; 

  }

  @override
  Future<List<Product>> searchProductsByTerm(String term) {
    // TODO: implement searchProductsByTerm
    throw UnimplementedError();
  }

}
