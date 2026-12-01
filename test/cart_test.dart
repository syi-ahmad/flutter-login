import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:aplikasi_kasir/pages/cart.dart';

void main() {
  testWidgets('total mengikuti jumlah item dan diskon', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final keranjang = [
      {
        'nama': 'Kopi Susu Aren',
        'harga': 22000,
        'jumlah': 3,
        'ikon': Icons.coffee,
        'warna': const Color(0xFFF4F0FF),
      },
    ];

    await tester.pumpWidget(MaterialApp(home: CartPage(keranjang: keranjang)));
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
}
