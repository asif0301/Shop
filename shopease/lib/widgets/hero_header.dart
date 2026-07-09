part of '../main.dart';

class HeroHeader extends StatelessWidget {
  const HeroHeader({super.key, required this.status});

  final FirebaseStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      padding: const EdgeInsets.all(20),
      constraints: const BoxConstraints(minHeight: 188),
      decoration: BoxDecoration(
        color: const Color(0xFF0B3954),
        borderRadius: BorderRadius.circular(8),
        image: const DecorationImage(
          image: NetworkImage(
            'https://images.unsplash.com/photo-1607082349566-187342175e2f?auto=format&fit=crop&w=1600&q=80',
          ),
          fit: BoxFit.cover,
          opacity: 0.25,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              Icon(
                status.isConnected ? Icons.cloud_done : Icons.cloud_off,
                color: status.isConnected
                    ? const Color(0xFF9BE7C3)
                    : const Color(0xFFFFD166),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  status.message,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Everything you need, delivered with ease',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              height: 1.08,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Browse curated products, add them to cart, and place Firebase-backed orders.',
            style: TextStyle(color: Color(0xFFE9F2F8), fontSize: 15),
          ),
        ],
      ),
    );
  }
}
