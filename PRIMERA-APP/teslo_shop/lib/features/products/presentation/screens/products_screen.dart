import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:go_router/go_router.dart';
import 'package:teslo_app_renovate/features/products/presentation/providers/providers_presentation.dart';
import 'package:teslo_app_renovate/features/products/presentation/widgets/product_card.dart';
import 'package:teslo_app_renovate/features/shared/widgets/side_menu.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      drawer: SideMenu( scaffoldKey: scaffoldKey ),
      appBar: AppBar(
        title: const Text('Products'),
        actions: [
          IconButton(
            onPressed: (){}, 
            icon: const Icon( Icons.search_rounded)
          )
        ],
      ),
      body: const _ProductsView(),
      floatingActionButton: FloatingActionButton.extended(
        label: const Text('Nuevo producto'),
        icon: const Icon( Icons.add ),
        onPressed: () {
          context.push('/product/new');
        },
      ),
    );
  }
}


class _ProductsView extends ConsumerStatefulWidget {
  const _ProductsView();

  @override
  _ProductsViewState createState() => _ProductsViewState();
}

class _ProductsViewState extends ConsumerState<_ProductsView> {

  @override
  void initState() {
    super.initState();
    scrollController.addListener((){
      if ((scrollController.position.pixels + 400) >= scrollController.position.maxScrollExtent){
        ref.read(productsProvider.notifier).loadNextPage(); // cargar la siguiente página de productos
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final productState = ref.watch(productsProvider); // escuchar los cambios del provider
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: MasonryGridView.count(
        physics: const BouncingScrollPhysics(),
        controller: scrollController,
        crossAxisCount: 2,
        mainAxisSpacing: 20, // Espacio vertical entre los items
        crossAxisSpacing: 35, // Espacio horizontal entre los items
        itemCount: productState.products.length,
        itemBuilder: (context, index)  {
          final product = productState.products[index];
          return GestureDetector(
            child: ProductCard( product: product ),
            onTap: () => context.push('/product/${product.id}'),
          );
        },
      ),
    );
  }
}