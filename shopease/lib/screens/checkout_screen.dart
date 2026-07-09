part of '../main.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({
    super.key,
    required this.cart,
    required this.orderService,
  });

  final CartModel cart;
  final OrderService orderService;

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final nameController = TextEditingController(text: 'Shopease Customer');
  final phoneController = TextEditingController(text: '+1 555 0100');
  final addressController = TextEditingController(text: '123 Market Street');
  final noteController = TextEditingController();
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    addressController.dispose();
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Customer name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: addressController,
                  minLines: 2,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Delivery address',
                    prefixIcon: Icon(Icons.location_on_outlined),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: noteController,
                  decoration: const InputDecoration(
                    labelText: 'Delivery note',
                    prefixIcon: Icon(Icons.edit_note_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      children: [
                        TotalRow(label: 'Subtotal', amount: cart.subtotal),
                        TotalRow(label: 'Delivery', amount: cart.deliveryFee),
                        TotalRow(label: 'Tax', amount: cart.tax),
                        const Divider(),
                        TotalRow(
                          label: 'Total',
                          amount: cart.total,
                          isTotal: true,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: FilledButton.icon(
                onPressed: isLoading ? null : _placeOrder,
                icon: const Icon(Icons.verified_user_outlined),
                label: const Text('Place order'),
              ),
            ),
    );
  }

  Future<void> _placeOrder() async {
    if (nameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      _message('Add name, phone, and address');
      return;
    }
    setState(() => isLoading = true);
    try {
      final orderId = await widget.orderService.createOrder(
        cart: widget.cart,
        customerName: nameController.text.trim(),
        phone: phoneController.text.trim(),
        address: addressController.text.trim(),
        note: noteController.text.trim(),
      );
      widget.cart.clear();
      if (!mounted) return;
      Navigator.pop(context);
      _message('Order placed: $orderId');
    } catch (error) {
      _message('Checkout failed: $error');
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  void _message(String value) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(value)));
  }
}
