

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teslo_app_renovate/features/auth/presentation/providers/auth_provider.dart';
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';
import 'package:teslo_app_renovate/features/products/infrastructure/products_infrastructure.dart';
import 'package:teslo_app_renovate/features/products/infrastructure/repositories/product_repository_impl.dart';

final productRepositoryProvider = Provider<ProductsRepository>((ref) {

  final accesToken = ref.watch(authProvider).user?.token ?? '';

  final productRepository = ProductRepositoryImpl(
    ProductDatasourceImpl(
      accesToken: accesToken
    )
  );

  return productRepository;
});