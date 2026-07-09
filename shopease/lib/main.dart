import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

part 'app/shopease_app.dart';
part 'app/shop_shell.dart';
part 'models/cart.dart';
part 'models/firebase_status.dart';
part 'models/product.dart';
part 'screens/auth_screen.dart';
part 'screens/cart_page.dart';
part 'screens/category_page.dart';
part 'screens/checkout_screen.dart';
part 'screens/home_page.dart';
part 'screens/product_detail_screen.dart';
part 'screens/profile_page.dart';
part 'services/auth_service.dart';
part 'services/firebase_bootstrap.dart';
part 'services/order_service.dart';
part 'services/product_service.dart';
part 'widgets/brand_title.dart';
part 'widgets/hero_header.dart';
part 'widgets/product_card.dart';
part 'widgets/product_grid.dart';
part 'widgets/total_row.dart';

final currency = NumberFormat.simpleCurrency();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final firebaseStatus = await FirebaseBootstrap.start();
  runApp(ShopeaseApp(firebaseStatus: firebaseStatus));
}
