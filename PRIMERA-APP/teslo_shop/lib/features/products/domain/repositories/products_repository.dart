
import 'package:teslo_app_renovate/features/products/domain/entities/product.dart';

abstract class ProductsRepository {
  Future<List<Product>> getProductsByPage({int limit = 10, int offset = 0});
  Future<Product?> getProductById(String id);

  Future<List<Product>> searchProductsByTerm(String term);
  Future<Product> createUpdateProductsByTerm(Map<String, dynamic> product); 

}