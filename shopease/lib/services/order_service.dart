part of '../main.dart';

class OrderService {
  OrderService(this.firebaseStatus);

  final FirebaseStatus firebaseStatus;

  Future<String> createOrder({
    required CartModel cart,
    required String customerName,
    required String phone,
    required String address,
    required String note,
  }) async {
    if (!firebaseStatus.isConnected) {
      return 'DEMO-${DateTime.now().millisecondsSinceEpoch}';
    }

    final doc = await FirebaseFirestore.instance.collection('orders').add({
      'customerName': customerName,
      'phone': phone,
      'address': address,
      'note': note,
      'uid': FirebaseAuth.instance.currentUser?.uid,
      'subtotal': cart.subtotal,
      'deliveryFee': cart.deliveryFee,
      'tax': cart.tax,
      'total': cart.total,
      'status': 'processing',
      'createdAt': FieldValue.serverTimestamp(),
      'items': cart.items
          .map(
            (item) => {
              'productId': item.product.id,
              'name': item.product.name,
              'price': item.product.price,
              'quantity': item.quantity,
              'total': item.total,
            },
          )
          .toList(),
    });
    return doc.id;
  }
}
