import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';

class CartPage extends StatefulWidget {
  final List<Map<String, dynamic>> keranjang;

  const CartPage({super.key, required this.keranjang});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  bool _diskonAktif = true;

  int _hitungSubtotal() {
    int subtotal = 0;
    for (var item in widget.keranjang) {
      subtotal += (item['harga'] as int) * (item['jumlah'] as int);
    }
    return subtotal;
  }

  int _hitungDiskon(int subtotal) {
    if (!_diskonAktif) {
      return 0;
    }
    if (subtotal < 10000) {
      return 0;
    }
    return 10000;
  }

  int _hitungPajak(int subtotal, int diskon) {
    return ((subtotal - diskon) * 0.1).round();
  }

  void _tambahItem(int index) {
    setState(() {
      widget.keranjang[index]['jumlah'] =
          (widget.keranjang[index]['jumlah'] as int) + 1;
    });
  }

  void _kurangiItem(int index) {
    setState(() {
      int jumlah = widget.keranjang[index]['jumlah'] as int;
      if (jumlah > 1) {
        widget.keranjang[index]['jumlah'] = jumlah - 1;
      } else {
        widget.keranjang.removeAt(index);
      }
    });
  }

  void _hapusSemua() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text('Hapus semua pesanan?'),
          content: const Text('Semua item akan dihapus dari keranjang.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                setState(() {
                  widget.keranjang.clear();
                  _diskonAktif = true;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Keranjang dikosongkan')),
                );
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  void _simpanDraft() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pesanan disimpan sebagai draft'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _lanjutkan(int total) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Melanjutkan pembayaran ${formatRupiah(total)}'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int subtotal = _hitungSubtotal();
    int diskon = _hitungDiskon(subtotal);
    int pajak = _hitungPajak(subtotal, diskon);
    int total = subtotal - diskon + pajak;

    Widget isiPesanan = widget.keranjang.isEmpty
        ? _buildKosong()
        : _buildDaftarItem();

    Widget bagianBawah = widget.keranjang.isEmpty
        ? const SizedBox.shrink()
        : _buildBagianBawah(subtotal, diskon, pajak, total);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: warnaGround,
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildJudulPesanan(),
                      const SizedBox(height: 12),
                      Expanded(child: isiPesanan),
                      bagianBawah,
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        color: warnaPrimaryDeep,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0x1FFFFFFF),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daftar Pesanan',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.4,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Meja 04 · Dine in',
                      style: TextStyle(
                        color: Color(0xB8FFFFFF),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJudulPesanan() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Pesanan',
            style: TextStyle(
              color: warnaInk,
              fontSize: 18,
              fontWeight: FontWeight.w700,
              letterSpacing: -0.3,
            ),
          ),
        ),
        widget.keranjang.isEmpty ? const SizedBox.shrink() : _buildDiskonChip(),
      ],
    );
  }

  Widget _buildDiskonChip() {
    return GestureDetector(
      onTap: () {
        setState(() {
          _diskonAktif = !_diskonAktif;
        });
      },
      child: Container(
        height: 30,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: warnaPrimarySoft,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _diskonAktif ? Icons.check : Icons.add,
              color: warnaPrimary,
              size: 12,
            ),
            const SizedBox(width: 4),
            const Text(
              'Diskon',
              style: TextStyle(
                color: warnaPrimary,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaftarItem() {
    List<Widget> daftar = [];

    for (int i = 0; i < widget.keranjang.length; i++) {
      daftar.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _buildItem(i),
        ),
      );
    }

    daftar.add(_buildTambahPesanan());

    return ListView(padding: EdgeInsets.zero, children: daftar);
  }

  Widget _buildItem(int index) {
    Map<String, dynamic> item = widget.keranjang[index];
    int harga = item['harga'] as int;
    int jumlah = item['jumlah'] as int;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warnaSurface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D2E1D6B),
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: item['warna'] as Color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(item['ikon'] as IconData, color: warnaIkon, size: 36),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['nama'] as String,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: warnaInk,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${formatRupiah(harga)} / item',
                  style: const TextStyle(
                    color: warnaMuted,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatRupiah(harga * jumlah),
                style: const TextStyle(
                  color: warnaInk,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                height: 28,
                padding: const EdgeInsets.symmetric(horizontal: 2),
                decoration: BoxDecoration(
                  color: warnaGround,
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildTombolJumlah(
                      Icons.remove,
                      warnaMuted,
                      () => _kurangiItem(index),
                    ),
                    SizedBox(
                      width: 24,
                      child: Text(
                        '$jumlah',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: warnaInk,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    _buildTombolJumlah(
                      Icons.add,
                      warnaAccent,
                      () => _tambahItem(index),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTombolJumlah(IconData ikon, Color warna, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 24,
        height: 24,
        child: Icon(ikon, color: warna, size: 12),
      ),
    );
  }

  Widget _buildTambahPesanan() {
    return SizedBox(
      height: 42,
      child: TextButton(
        onPressed: () => Navigator.pop(context),
        style: TextButton.styleFrom(
          backgroundColor: warnaPrimarySoft,
          foregroundColor: warnaPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add, size: 16),
            SizedBox(width: 6),
            Text(
              'Tambah pesanan',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBagianBawah(int subtotal, int diskon, int pajak, int total) {
    return Column(
      children: [
        _buildRingkasan(subtotal, diskon, pajak, total),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(child: _buildTombolSekunder('Hapus', _hapusSemua)),
            const SizedBox(width: 10),
            Expanded(child: _buildTombolSekunder('Draft', _simpanDraft)),
          ],
        ),
        const SizedBox(height: 10),
        _buildTombolLanjutkan(total),
      ],
    );
  }

  Widget _buildRingkasan(int subtotal, int diskon, int pajak, int total) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: warnaSurface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F2E1D6B),
            blurRadius: 24,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildBarisRingkasan('Subtotal', formatRupiah(subtotal)),
          _buildBarisRingkasan(
            'Diskon',
            diskon == 0 ? 'Rp 0' : '-${formatRupiah(diskon)}',
            diskon == 0 ? warnaMuted : warnaAccentText,
          ),
          _buildBarisRingkasan('Pajak (10%)', formatRupiah(pajak)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: warnaPrimarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Total pembayaran',
                    style: TextStyle(
                      color: warnaMuted,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  formatRupiah(total),
                  style: const TextStyle(
                    color: warnaPrimary,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.8,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarisRingkasan(String label, String nilai, [Color? warnaNilai]) {
    return SizedBox(
      height: 22,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: warnaMuted,
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            nilai,
            style: TextStyle(
              color: warnaNilai ?? warnaInk,
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTombolSekunder(String label, VoidCallback onTap) {
    return SizedBox(
      height: 46,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: warnaSurface,
          foregroundColor: warnaMuted,
          elevation: 2,
          shadowColor: const Color(0x1A2E1D6B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(label),
      ),
    );
  }

  Widget _buildTombolLanjutkan(int total) {
    return SizedBox(
      height: 52,
      child: ElevatedButton(
        onPressed: () => _lanjutkan(total),
        style: ElevatedButton.styleFrom(
          backgroundColor: warnaPrimary,
          foregroundColor: Colors.white,
          elevation: 3,
          shadowColor: const Color(0x475A3FD6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Lanjutkan'),
            SizedBox(width: 6),
            Icon(Icons.chevron_right, size: 17),
          ],
        ),
      ),
    );
  }

  Widget _buildKosong() {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: warnaPrimarySoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.shopping_bag_outlined,
                color: warnaPrimary,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                color: warnaInk,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pilih produk di halaman Kasir untuk mulai membuat pesanan.',
              textAlign: TextAlign.center,
              style: TextStyle(color: warnaMuted, fontSize: 12.5, height: 1.5),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 42,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  backgroundColor: warnaPrimarySoft,
                  foregroundColor: warnaPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add, size: 16),
                    SizedBox(width: 6),
                    Text(
                      'Tambah pesanan',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
