part of '../main.dart';

class ShopShell extends StatefulWidget {
  const ShopShell({
    super.key,
    required this.firebaseStatus,
    required this.productService,
    required this.orderService,
    required this.authService,
  });

  final FirebaseStatus firebaseStatus;
  final ProductService productService;
  final OrderService orderService;
  final AuthService authService;

  @override
  State<ShopShell> createState() => _ShopShellState();
}

class _ShopShellState extends State<ShopShell> {
  final cart = CartModel();
  final favoriteIds = <String>{};
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    cart.addListener(_refresh);
  }

  @override
  void dispose() {
    cart.removeListener(_refresh);
    cart.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Product>>(
      stream: widget.productService.watchProducts(),
      builder: (context, snapshot) {
        final products = snapshot.data ?? const <Product>[];
        final isLoading =
            snapshot.connectionState == ConnectionState.waiting &&
            products.isEmpty;
        final pages = [
          HomePage(
            products: products,
            isLoading: isLoading,
            firebaseStatus: widget.firebaseStatus,
            favoriteIds: favoriteIds,
            onAdd: _addToCart,
            onFavorite: _toggleFavorite,
          ),
          CategoryPage(
            products: products,
            isLoading: isLoading,
            favoriteIds: favoriteIds,
            onAdd: _addToCart,
            onFavorite: _toggleFavorite,
          ),
          CartPage(cart: cart, orderService: widget.orderService),
          ProfilePage(
            firebaseStatus: widget.firebaseStatus,
            cartCount: cart.itemCount,
            favoriteCount: favoriteIds.length,
            onSignOut: _signOut,
          ),
        ];

        return Scaffold(
          appBar: AppBar(
            title: BrandTitle(title: _title),
            actions: [
              IconButton(
                tooltip: 'Seed Firebase products',
                onPressed: widget.firebaseStatus.isConnected
                    ? () async {
                        await widget.productService.seedDemoProducts();
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Demo products synced to Firebase'),
                          ),
                        );
                      }
                    : null,
                icon: const Icon(Icons.cloud_upload_outlined),
              ),
              Badge(
                isLabelVisible: cart.itemCount > 0,
                label: Text('${cart.itemCount}'),
                child: IconButton(
                  tooltip: 'Cart',
                  onPressed: () => setState(() => currentIndex = 2),
                  icon: const Icon(Icons.shopping_bag_outlined),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SafeArea(
            child: IndexedStack(index: currentIndex, children: pages),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: (index) =>
                setState(() => currentIndex = index),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.category_outlined),
                selectedIcon: Icon(Icons.category),
                label: 'Category',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: cart.itemCount > 0,
                  label: Text('${cart.itemCount}'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: cart.itemCount > 0,
                  label: Text('${cart.itemCount}'),
                  child: const Icon(Icons.shopping_cart),
                ),
                label: 'Cart',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }

  String get _title => switch (currentIndex) {
    0 => 'Shopease',
    1 => 'Categories',
    2 => 'Cart',
    _ => 'Profile',
  };

  void _addToCart(Product product) {
    cart.add(product);
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('${product.name} added')));
  }

  void _toggleFavorite(Product product) {
    setState(() {
      favoriteIds.contains(product.id)
          ? favoriteIds.remove(product.id)
          : favoriteIds.add(product.id);
    });
  }

  Future<void> _signOut() async {
    await widget.authService.signOut();
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (context) =>
            ShopeaseApp(firebaseStatus: widget.firebaseStatus),
      ),
    );
  }
}
