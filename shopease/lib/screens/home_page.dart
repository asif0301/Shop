part of '../main.dart';

class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.products,
    required this.isLoading,
    required this.firebaseStatus,
    required this.favoriteIds,
    required this.onAdd,
    required this.onFavorite,
  });

  final List<Product> products;
  final bool isLoading;
  final FirebaseStatus firebaseStatus;
  final Set<String> favoriteIds;
  final ValueChanged<Product> onAdd;
  final ValueChanged<Product> onFavorite;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchController = TextEditingController();
  String term = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final products = widget.products.where((product) {
      final query = term.toLowerCase().trim();
      return query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
    }).toList();
    final categories = widget.products.map((e) => e.category).toSet().toList()
      ..sort();

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: HeroHeader(status: widget.firebaseStatus)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: TextField(
              controller: searchController,
              onChanged: (value) => setState(() => term = value),
              decoration: const InputDecoration(
                hintText: 'Search products',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: Row(
              children: [
                _StatCard(
                  'Products',
                  '${widget.products.length}',
                  Icons.inventory_2,
                ),
                const SizedBox(width: 8),
                _StatCard(
                  'Saved',
                  '${widget.favoriteIds.length}',
                  Icons.favorite,
                ),
                const SizedBox(width: 8),
                _StatCard(
                  'Categories',
                  '${categories.length}',
                  Icons.grid_view,
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: 94,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: categories
                  .map(
                    (category) => Container(
                      width: 112,
                      margin: const EdgeInsets.only(right: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.category_outlined),
                          const SizedBox(height: 8),
                          Text(category, overflow: TextOverflow.ellipsis),
                        ],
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

class _StatCard extends StatelessWidget {
  const _StatCard(this.label, this.value, this.icon);

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Icon(icon, color: Theme.of(context).colorScheme.primary),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w900)),
              Text(label, overflow: TextOverflow.ellipsis),
            ],
          ),
        ),
      ),
    );
  }
}
