part of '../main.dart';

class ProductGrid extends StatelessWidget {
  const ProductGrid({
    super.key,
    required this.products,
    required this.isLoading,
    required this.favoriteIds,
    required this.onAdd,
    required this.onFavorite,
  });

  final List<Product> products;
  final bool isLoading;
  final Set<String> favoriteIds;
  final ValueChanged<Product> onAdd;
  final ValueChanged<Product> onFavorite;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (products.isEmpty) {
      return const SliverFillRemaining(
        child: Center(child: Text('No products found')),
      );
    }
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final columns = width >= 1100
              ? 4
              : width >= 760
              ? 3
              : 2;
          return SliverGrid.builder(
            itemCount: products.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: width < 480 ? 0.62 : 0.72,
            ),
            itemBuilder: (context, index) {
              final product = products[index];
              return ProductCard(
                product: product,
                isFavorite: favoriteIds.contains(product.id),
                onAdd: () => onAdd(product),
                onFavorite: () => onFavorite(product),
              );
            },
          );
        },
      ),
    );
  }
}
