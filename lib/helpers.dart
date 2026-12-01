import 'package:material_ui/material_ui.dart';

// Warna diambil dari desain Paper "Warm Ocean".
const Color warnaGround = Color(0xFFF7F5FA);
const Color warnaSurface = Color(0xFFFFFFFF);
const Color warnaInk = Color(0xFF211A33);
const Color warnaMuted = Color(0xFF6F6883);
const Color warnaPrimary = Color(0xFF5A3FD6);
const Color warnaPrimaryDeep = Color(0xFF34206F);
const Color warnaPrimarySoft = Color(0xFFEFEBFC);
const Color warnaAccent = Color(0xFFFF7A45);
const Color warnaAccentText = Color(0xFFB5471F);
const Color warnaAccentSoft = Color(0xFFFFF0E9);
const Color warnaIkon = Color(0xFF3B2A6E);
const Color warnaIkonMuted = Color(0xFF8B84A0);
const Color warnaFaint = Color(0xFF9A93AC);
const Color warnaLine = Color(0xFFECE8F3);

String formatRupiah(int angka) {
  String hasil = angka.toString();
  String hasilDenganTitik = '';
  int hitung = 0;

  for (int i = hasil.length - 1; i >= 0; i--) {
    hasilDenganTitik = '${hasil[i]}$hasilDenganTitik';
    hitung++;
    if (hitung == 3 && i != 0) {
      hasilDenganTitik = '.$hasilDenganTitik';
      hitung = 0;
    }
  }

  return 'Rp $hasilDenganTitik';
}
