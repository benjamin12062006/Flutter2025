import 'package:flutter_riverpod/legacy.dart';
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';
import 'package:teslo_app_renovate/features/products/presentation/providers/products_repostitory_provider.dart';


final productProvider = StateNotifierProvider.autoDispose
    .family<ProductNotifier, ProducState, String>((ref, productId) {
      final productRepository = ref.watch(productRepositoryProvider);

      return ProductNotifier(
        productsRepository: productRepository,
        productId: productId
      );
    }
);






class ProductNotifier extends StateNotifier<ProducState> {
  final ProductsRepository productsRepository;

  ProductNotifier({
    required this.productsRepository,
    required String productId
  }):super(ProducState(id: productId)) {
    loadProduct();
  }

  Product newEmptyProduct() {
    return Product(
      id: 'new',
      title: '',
      description: '',
      price: 0,
      stock: 0,
      sizes: [],
      slug: '',
      tags: [],
      images: [],
      gender: 'men'
    );
  }

  Future<void> loadProduct() async {
    try {

      if( state.id == 'new') {

        state = state.copyWith(
          isLoading: false,
          product: newEmptyProduct()
        );
        return;
      }

      final product =  await productsRepository.getProductById(state.id); // llamar al repositorio

      state = state.copyWith(
        isLoading: false,
        product: product
      );
    } catch (e) {
      print('Error loading product: $e');
    }
  }


}



class ProducState {
  final String id;
  final Product? product;
  final bool isLoading;
  final bool isSaving;


  ProducState({
    required this.id,
    this.product,
    this.isLoading = true,
    this.isSaving = false
  });


  ProducState copyWith({
    String? id,
    Product? product,
    bool? isLoading,
    bool? isSaving
  }) => ProducState(
    id: id ?? this.id,
    product: product ?? this.product,
    isLoading: isLoading ?? this.isLoading,
    isSaving: isSaving ?? this.isSaving
  );

}