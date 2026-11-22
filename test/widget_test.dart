import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_kasir/main.dart';

void main() {
  testWidgets('Halaman login tampil', (WidgetTester tester) async {
    await tester.pumpWidget(const KasirApp());

    expect(find.text('Login Aplikasi Kasir'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
