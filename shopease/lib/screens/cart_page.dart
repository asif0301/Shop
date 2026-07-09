part of '../main.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key, required this.cart, required this.orderService});

  final CartModel cart;
  final OrderService orderService;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    widget.cart.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.cart.removeListener(_refresh);
    super.dispose();
  }

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;
    if (cart.items.isEmpty) {
      return const Center(child: Text('Your cart is empty'));
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ...cart.items.map(
          (item) => Card(
            child: ListTile(
              leading: Image.network(
                item.product.imageUrl,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.image),
              ),
              title: Text(item.product.name),
              subtitle: Text(currency.format(item.product.price)),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => cart.decrease(item.product.id),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text('${item.quantity}'),
                  IconButton(
                    onPressed: () => cart.add(item.product),
                    icon: const Icon(Icons.add_circle_outline),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                TotalRow(label: 'Subtotal', amount: cart.subtotal),
                TotalRow(label: 'Delivery', amount: cart.deliveryFee),
                TotalRow(label: 'Tax', amount: cart.tax),
                const Divider(),
                TotalRow(label: 'Total', amount: cart.total, isTotal: true),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        FilledButton.icon(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) =>
                  CheckoutScreen(cart: cart, orderService: widget.orderService),
            ),
          ),
          icon: const Icon(Icons.lock_outline),
          label: const Text('Checkout'),
        ),
        TextButton.icon(
          onPressed: cart.clear,
          icon: const Icon(Icons.delete_outline),
          label: const Text('Clear cart'),
        ),
      ],
    );
  }
}
