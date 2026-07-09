part of '../main.dart';

class ShopeaseApp extends StatelessWidget {
  const ShopeaseApp({super.key, required this.firebaseStatus});

  final FirebaseStatus firebaseStatus;

  @override
  Widget build(BuildContext context) {
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1565C0),
      primary: const Color(0xFF1565C0),
      secondary: const Color(0xFFFF8F00),
      tertiary: const Color(0xFF00897B),
      surface: const Color(0xFFFBFCFE),
    );

    return MaterialApp(
      title: 'Shopease',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF4F7FB),
        appBarTheme: const AppBarTheme(centerTitle: false),
        navigationBarTheme: NavigationBarThemeData(
          indicatorColor: const Color(0xFFE3F2FD),
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
      home: AuthScreen(
        firebaseStatus: firebaseStatus,
        authService: AuthService(firebaseStatus),
        childBuilder: () => ShopShell(
          firebaseStatus: firebaseStatus,
          productService: ProductService(firebaseStatus),
          orderService: OrderService(firebaseStatus),
          authService: AuthService(firebaseStatus),
        ),
      ),
    );
  }
}
