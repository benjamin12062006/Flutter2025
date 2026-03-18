




import 'package:flutter_riverpod/legacy.dart';
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';
import 'package:teslo_app_renovate/features/products/presentation/providers/products_repostitory_provider.dart';




//state notifier provider:


final productsProvider = StateNotifierProvider<ProductsNotifier, ProductsState>((ref) {
  final productsRepository = ref.watch(productRepositoryProvider);
  return ProductsNotifier(
    productsRepository: productsRepository
  );
});




class ProductsNotifier extends StateNotifier<ProductsState>{

  final ProductsRepository productsRepository;


  ProductsNotifier({
    required this.productsRepository
  }): super(ProductsState()){ // inicializar el estado con product state
    loadNextPage();
  }

  Future<bool> createOrUpdateProduct(Map<String, dynamic> productLike) async {
    try {
      final product = await productsRepository.createUpdateProductsByTerm(productLike);
      final isProductInList = state.products.any((element) => element.id == product.id); // any devuelve true si algun elemento cumple la condicion

      if (!isProductInList){
        state = state.copyWith(
          products: [...state.products, product]
        );
        return true;
      }

      state = state.copyWith(
        products: state.products.map(
          (element) => (element.id == product.id) ? product : element
        ).toList() // si el id del elemento es igual al id del producto, lo reemplazo, si no, lo dejo igual
      );

      return true;
      
    } catch (e) {
      return false;
    }
  }

  Future loadNextPage() async {
    if (state.isLastPage || state.isLoading) return; // si es la ultima pagina o estoy cargando, no hago nada
    state = state.copyWith(
      isLoading: true
    );
    final products = await productsRepository
      .getProductsByPage(limit: state.limit, offset: state.offset);

    if(products.isEmpty){
      state = state.copyWith(
        isLoading: false,
        isLastPage: true
      );
      return;
    }
    state = state.copyWith(
      isLastPage: false, // cada vez que cargo una pagina, no es la ultima
      isLoading: false, // cada vez que cargo una pagina, no estoy cargando
      offset: state.offset + state.limit, // cada vez que cargo una pagina, aumento el offset
      products: [...state.products, ...products] // concatenar los productos viejos con los nuevos
    );
  }

}





class ProductsState {

  final List<Product> products;
  final bool isLoading;
  final int limit;
  final int offset;
  final bool isLastPage;

  ProductsState({
    this.products = const [],
    this.isLoading = false,
    this.limit = 10,
    this.offset = 0,
    this.isLastPage = false
  });

  ProductsState copyWith({
    List<Product>? products,
    bool? isLoading,
    int? limit,
    int? offset,
    bool? isLastPage
  }) => ProductsState(
    products: products ?? this.products,
    isLoading: isLoading ?? this.isLoading,
    limit: limit ?? this.limit,
    offset: offset ?? this.offset,
    isLastPage: isLastPage ?? this.isLastPage
  );
}