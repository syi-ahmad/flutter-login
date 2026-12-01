import 'package:flutter_test/flutter_test.dart';

import 'package:aplikasi_kasir/helpers.dart';

void main() {
  test('formatRupiah memberi titik ribuan', () {
    expect(formatRupiah(0), 'Rp 0');
    expect(formatRupiah(12000), 'Rp 12.000');
    expect(formatRupiah(101200), 'Rp 101.200');
    expect(formatRupiah(1000000), 'Rp 1.000.000');
  });
}
