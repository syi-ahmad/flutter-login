import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:aplikasi_kasir/pages/cart.dart';
import 'package:aplikasi_kasir/providers/cart_provider.dart';

void main() {
  testWidgets('total mengikuti jumlah item dan diskon', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final cart = CartProvider()
      ..addToCart({
        'id': 'kopi_susu_aren',
        'nama': 'Kopi Susu Aren',
        'harga': 22000,
      })
      ..incrementQuantity('kopi_susu_aren')
      ..incrementQuantity('kopi_susu_aren');

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: cart,
        child: const MaterialApp(home: CartPage()),
      ),
    );
    await tester.pumpAndSettle();

    // 66.000 - 10.000 + 5.600
    expect(find.text('Rp 61.600'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add).first);
    await tester.pump();

    // 88.000 - 10.000 + 7.800
    expect(find.text('Rp 85.800'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.check));
    await tester.pump();

    // 88.000 + 8.800
    expect(find.text('Rp 96.800'), findsOneWidget);
  });

  testWidgets('item hilang saat jumlah dikurangi sampai nol', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final cart = CartProvider()
      ..addToCart({
        'id': 'donat_cokelat',
        'nama': 'Donat Cokelat',
        'harga': 12000,
      });

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: cart,
        child: const MaterialApp(home: CartPage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.remove).first);
    await tester.pump();

    expect(find.text('Keranjang masih kosong'), findsOneWidget);
    expect(cart.items, isEmpty);
  });
}
