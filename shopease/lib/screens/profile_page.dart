part of '../main.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.firebaseStatus,
    required this.cartCount,
    required this.favoriteCount,
    required this.onSignOut,
  });

  final FirebaseStatus firebaseStatus;
  final int cartCount;
  final int favoriteCount;
  final Future<void> Function() onSignOut;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: const Icon(Icons.person, color: Colors.white),
            ),
            title: const Text('Shopease Customer'),
            subtitle: const Text('Manage your shopping profile'),
          ),
        ),
        Card(
          child: Column(
            children: [
              ListTile(
                leading: const Icon(Icons.favorite),
                title: const Text('Saved products'),
                trailing: Text('$favoriteCount'),
              ),
              ListTile(
                leading: const Icon(Icons.shopping_cart),
                title: const Text('Cart items'),
                trailing: Text('$cartCount'),
              ),
              ListTile(
                leading: Icon(
                  firebaseStatus.isConnected
                      ? Icons.cloud_done
                      : Icons.cloud_off,
                ),
                title: const Text('Firebase status'),
                subtitle: Text(firebaseStatus.message),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: onSignOut,
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}
