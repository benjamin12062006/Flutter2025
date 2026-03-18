
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';

class ProductRepositoryImpl implements ProductsRepository {

  final ProductDatasource datasource;

  ProductRepositoryImpl(this.datasource);

  @override
  Future<Product> createUpdateProductsByTerm(Map<String, dynamic> product) {
    return datasource.createUpdateProductsByTerm(product);
  }

  @override
  Future<Product?> getProductById(String id) {
    return datasource.getProductById(id);
  }

  @override
  Future<List<Product>> getProductsByPage({int limit = 10, int offset = 0}) {
    return datasource.getProductsByPage(limit: limit, offset: offset);
  }

  @override
  Future<List<Product>> searchProductsByTerm(String term) {
    return datasource.searchProductsByTerm(term);
  }
  // Implementación pendiente
  // Aquí se usaría el ProductDatasourceImpl
}
