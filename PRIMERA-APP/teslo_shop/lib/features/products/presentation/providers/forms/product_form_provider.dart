
import 'package:flutter_riverpod/legacy.dart';
import 'package:formz/formz.dart';
import 'package:teslo_app_renovate/config/config.dart';
import 'package:teslo_app_renovate/features/products/domain/products_domain.dart';
import 'package:teslo_app_renovate/features/products/presentation/providers/providers_presentation.dart';
import 'package:teslo_app_renovate/features/shared/shared.dart';

final productFormProvider = StateNotifierProvider.autoDispose
    .family<ProductFormProvider, ProductFormState, Product>(
      (ref, product) {

        // final createUpdateCallback = ref.watch(productRepositoryProvider).createUpdateProductsByTerm;
        final createUpdateCallback = ref.watch(productsProvider.notifier).createOrUpdateProduct;

        return ProductFormProvider(
          product: product,
          onSubmitCallback: createUpdateCallback
        );
      },
    );

class ProductFormProvider extends StateNotifier<ProductFormState> {
  final Future<bool> Function(Map<String, dynamic> productLike)? onSubmitCallback;

  ProductFormProvider({
    this.onSubmitCallback,
    required Product product
  }): super(
    ProductFormState(
      id: product.id,
      title: Title.dirty(product.title),
      slug: Slug.dirty(product.slug),
      price: Price.dirty(product.price),
      inStock: Stock.dirty(product.stock),
      description: product.description,
      sizes: product.sizes,
      gender: product.gender,
      tags: product.tags.join(', '), // join para convertir List<String> a String
      images: product.images,
      isFormValid: true
    )
  );



  void onTitleChanged(String value) {
    state = state.copyWith(
      title: Title.dirty(value),
      isFormValid: Formz.validate([ // 
        Title.dirty(value),
        Slug.dirty(state.slug.value),
        Price.dirty(state.price.value),
        Stock.dirty(state.inStock.value)
      ])
    );
  }

  void onSlugChanged(String value) {
    state = state.copyWith(
      slug: Slug.dirty(value),
      isFormValid: Formz.validate([ // 
        Title.dirty(state.title.value),
        Slug.dirty(value),
        Price.dirty(state.price.value),
        Stock.dirty(state.inStock.value)
      ])
    );
  }

  Future<bool> onFormsSubmit() async {
    _touchedEverything();
    if ( !state.isFormValid) return false;
    if ( onSubmitCallback == null) return true; // si no hay callback, solo validamos el formulario

    final productsLike = {
      'id': (state.id == 'new') ? null : state.id,
      'title': state.title.value,
      'price': state.price.value,
      'description': state.description,
      'slug': state.slug.value,
      'sizes': state.sizes,
      'gender': state.gender,
      'tags': state.tags.split(','), // split para convertir String a List<String>
      'images': state.images.map(
        (image) => image.replaceAll('${Environment.apiUrl}/files/product/', '')
      ).toList(),
      'stock': state.inStock.value,
    };
    print(productsLike);

    try {
      return await onSubmitCallback!(productsLike);

    } catch (e) {
      return false;
    }

  }

  void updateProductImage(String path){
    state = state.copyWith(
      images: [...state.images, path]
    );
  }

  void _touchedEverything() {
    state = state.copyWith(
      isFormValid: Formz.validate([
        Title.dirty(state.title.value),
        Slug.dirty(state.slug.value),
        Price.dirty(state.price.value),
        Stock.dirty(state.inStock.value)
      ])
    );  
  }

  void onPriceChanged(double value) {
    state = state.copyWith(
      price: Price.dirty(value),
      isFormValid: Formz.validate([ // 
        Title.dirty(state.title.value),
        Slug.dirty(state.slug.value),
        Price.dirty(value),
        Stock.dirty(state.inStock.value)
      ])
    );
  }

  void onStockChanged(int value) {
    state = state.copyWith(
      inStock: Stock.dirty(value),
      isFormValid: Formz.validate([ // 
        Title.dirty(state.title.value),
        Slug.dirty(state.slug.value),
        Price.dirty(state.price.value),
        Stock.dirty(value)
      ])
    );
  }

  void onSizesChanged( List<String> sizes){
    state = state.copyWith(
      sizes: sizes
    );
  }

  void onGenderChanged(String gender) {
    state = state.copyWith(
      gender: gender
    );
  }
  void onDescriptionChanged(String description) {
    state = state.copyWith(
      description: description
    );
  }

  void onTagsChanged(String tags) {
    state = state.copyWith(
      tags: tags // split para convertir String a List<String>
    );
  }



}







class ProductFormState {
  final String? id;
  final Title title;
  final Slug slug;
  final String description;
  final Price price;
  final List<String> sizes;
  final String gender;
  final String tags;
  final List<String> images;
  final Stock inStock;
  final bool isFormValid;


  ProductFormState({
    this.id,
    this.title = const Title.dirty(''),
    this.slug = const Slug.dirty(''),
    this.description = '',
    this.price = const Price.dirty(0.0),
    this.sizes = const [],
    this.gender = '',
    this.tags = '',
    this.images = const [],
    this.inStock = const Stock.pure(), // default 0
    this.isFormValid = false
  });



  ProductFormState copyWith({
    String? id,
    Title? title,
    Slug? slug,
    String? description,
    Price? price,
    List<String>? sizes,
    String? gender,
    String? tags,
    List<String>? images,
    Stock? inStock,
    bool? isFormValid
  }) => ProductFormState(
    id: id ?? this.id,
    title: title ?? this.title,
    slug: slug ?? this.slug,
    description: description ?? this.description,
    price: price ?? this.price,
    sizes: sizes ?? this.sizes,
    gender: gender ?? this.gender,
    tags: tags ?? this.tags,
    images: images ?? this.images,
    inStock: inStock ?? this.inStock,
    isFormValid: isFormValid ?? this.isFormValid
  );

}