import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopease/main.dart';

void main() {
  testWidgets('Shopease opens catalog from demo mode', (tester) async {
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const ShopeaseApp(
        firebaseStatus: FirebaseStatus(
          isConnected: false,
          message: 'Demo mode',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    await tester.tap(find.text('Continue in demo mode'));
    await tester.pumpAndSettle();
    tester.takeException();

    expect(find.text('Shopease'), findsOneWidget);
    expect(find.text('Aura Wireless Headphones'), findsOneWidget);

    await tester.tap(find.text('Aura Wireless Headphones'));
    await tester.pumpAndSettle();
    tester.takeException();

    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pumpAndSettle();
    expect(find.text('Aura Wireless Headphones added'), findsOneWidget);
  });
}
