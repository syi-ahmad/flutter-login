import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'package:aplikasi_kasir/main.dart';
import 'package:aplikasi_kasir/pages/catalog.dart';
import 'package:aplikasi_kasir/providers/cart_provider.dart';

void main() {
  Widget buildApp() {
    return ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const KasirApp(),
    );
  }

  testWidgets('Halaman login tampil', (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    expect(find.text('Masuk ke akun'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });

  testWidgets('Login memvalidasi form lalu membuka katalog', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(buildApp());

    await tester.tap(find.text('Masuk'));
    await tester.pump();
    expect(find.text('Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'rani@warmocean.id',
    );
    await tester.enterText(find.byType(TextFormField).at(1), 'rahasia');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();

    expect(find.byType(CatalogPage), findsOneWidget);
  });
}
