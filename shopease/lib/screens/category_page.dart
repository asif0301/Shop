part of '../main.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({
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
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  String selected = 'All';

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      ...widget.products.map((product) => product.category).toSet().toList()
        ..sort(),
    ];
    final products = widget.products
        .where((product) => selected == 'All' || product.category == selected)
        .toList();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories
                  .map(
                    (category) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(category),
                        selected: selected == category,
                        onSelected: (_) => setState(() => selected = category),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        ProductGrid(
          products: products,
          isLoading: widget.isLoading,
          favoriteIds: widget.favoriteIds,
          onAdd: widget.onAdd,
          onFavorite: widget.onFavorite,
        ),
      ],
    );
  }
}
