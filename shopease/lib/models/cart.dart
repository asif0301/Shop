part of '../main.dart';

class CartItem {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  double get total => product.price * quantity;
}

class CartModel extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  int get itemCount =>
      _items.values.fold(0, (total, item) => total + item.quantity);

  double get subtotal =>
      _items.values.fold(0, (total, item) => total + item.total);

  double get deliveryFee => subtotal >= 75 || subtotal == 0 ? 0 : 6.99;

  double get tax => subtotal * 0.08;

  double get total => subtotal + deliveryFee + tax;

  void add(Product product) {
    final current = _items[product.id];
    _items[product.id] = CartItem(
      product: product,
      quantity: current == null ? 1 : current.quantity + 1,
    );
    notifyListeners();
  }

  void decrease(String productId) {
    final current = _items[productId];
    if (current == null) return;
    if (current.quantity == 1) {
      _items.remove(productId);
    } else {
      _items[productId] = CartItem(
        product: current.product,
        quantity: current.quantity - 1,
      );
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
