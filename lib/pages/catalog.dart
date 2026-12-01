import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../helpers.dart';
import 'cart.dart';
import 'profile.dart';

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  final TextEditingController _pencarianController = TextEditingController();
  final List<Map<String, dynamic>> _keranjang = [];

  String _kategoriDipilih = 'Semua';

  final List<Map<String, dynamic>> _produk = [
    {
      'nama': 'Kopi Susu Aren',
      'harga': 22000,
      'kategori': 'Minuman',
      'ikon': Icons.coffee,
      'warna': Color(0xFFF4F0FF),
    },
    {
      'nama': 'Matcha Latte',
      'harga': 26000,
      'kategori': 'Minuman',
      'ikon': Icons.local_cafe,
      'warna': Color(0xFFEDF7F0),
    },
    {
      'nama': 'Cinnamon Roll',
      'harga': 18000,
      'kategori': 'Lainnya',
      'ikon': Icons.bakery_dining,
      'warna': Color(0xFFFFF4E6),
    },
    {
      'nama': 'Nasi Goreng Kampung',
      'harga': 28000,
      'kategori': 'Makanan',
      'ikon': Icons.rice_bowl,
      'warna': Color(0xFFFFF1EA),
    },
    {
      'nama': 'Es Teh Lemon',
      'harga': 15000,
      'kategori': 'Minuman',
      'ikon': Icons.local_drink,
      'warna': Color(0xFFFBF6E4),
    },
    {
      'nama': 'Donat Cokelat',
      'harga': 12000,
      'kategori': 'Lainnya',
      'ikon': Icons.cookie,
      'warna': Color(0xFFFFF0E9),
    },
  ];

  @override
  void dispose() {
    _pencarianController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _produkYangTampil() {
    List<Map<String, dynamic>> hasil = [];
    String kataKunci = _pencarianController.text.toLowerCase();

    for (var produk in _produk) {
      bool cocokKategori =
          _kategoriDipilih == 'Semua' || produk['kategori'] == _kategoriDipilih;
      bool cocokNama = produk['nama'].toString().toLowerCase().contains(
        kataKunci,
      );

      if (cocokKategori && cocokNama) {
        hasil.add(produk);
      }
    }

    return hasil;
  }

  int _jumlahItem() {
    int jumlah = 0;
    for (var item in _keranjang) {
      jumlah += item['jumlah'] as int;
    }
    return jumlah;
  }

  int _totalHarga() {
    int total = 0;
    for (var item in _keranjang) {
      total += (item['harga'] as int) * (item['jumlah'] as int);
    }
    return total;
  }

  void _tambahKeKeranjang(Map<String, dynamic> produk) {
    setState(() {
      for (var item in _keranjang) {
        if (item['nama'] == produk['nama']) {
          item['jumlah'] = (item['jumlah'] as int) + 1;
          return;
        }
      }

      _keranjang.add({
        'nama': produk['nama'],
        'harga': produk['harga'],
        'ikon': produk['ikon'],
        'warna': produk['warna'],
        'jumlah': 1,
      });
    });
  }

  Future<void> _bukaKeranjang() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CartPage(keranjang: _keranjang)),
    );

    // Setelah kembali dari Cart, jumlah dan total di Catalog perlu diperbarui.
    setState(() {});
  }

  void _bukaProfil() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ProfilePage()),
    );
  }

  void _belumTersedia(String nama) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Halaman $nama belum tersedia')));
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> produkTampil = _produkYangTampil();
    int jumlahItem = _jumlahItem();
    int totalHarga = _totalHarga();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: warnaGround,
        body: Column(
          children: [
            _buildHeader(jumlahItem),
            _buildKategori(),
            Expanded(
              child: produkTampil.isEmpty
                  ? const Center(
                      child: Text(
                        'Produk tidak ditemukan',
                        style: TextStyle(color: warnaMuted, fontSize: 13),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: produkTampil.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 1.12,
                          ),
                      itemBuilder: (context, index) {
                        return _buildProdukCard(produkTampil[index]);
                      },
                    ),
            ),
            _buildRingkasanKeranjang(jumlahItem, totalHarga),
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(int jumlahItem) {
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
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kasir',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.8,
                            height: 1.15,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Selamat pagi, Rani · Shift pagi',
                          style: TextStyle(
                            color: Color(0xBDFFFFFF),
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: _bukaKeranjang,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: const Color(0x1FFFFFFF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.shopping_bag_outlined,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        if (jumlahItem > 0)
                          Positioned(
                            top: -4,
                            right: -4,
                            child: Container(
                              height: 18,
                              constraints: const BoxConstraints(minWidth: 18),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              decoration: BoxDecoration(
                                color: warnaAccent,
                                borderRadius: BorderRadius.circular(9),
                                border: Border.all(
                                  color: warnaPrimaryDeep,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '$jumlahItem',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    height: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: warnaSurface,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x1F140A3C),
                      blurRadius: 18,
                      offset: Offset(0, 6),
                    ),
                  ],
                ),
                child: TextField(
                  controller: _pencarianController,
                  onChanged: (value) => setState(() {}),
                  style: const TextStyle(color: warnaInk, fontSize: 13),
                  decoration: const InputDecoration(
                    hintText: 'Cari produk...',
                    hintStyle: TextStyle(
                      color: warnaMuted,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xFF8B84A0),
                      size: 20,
                    ),
                    prefixIconConstraints: BoxConstraints(
                      minWidth: 42,
                      minHeight: 42,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKategori() {
    List<String> daftarKategori = ['Semua', 'Makanan', 'Minuman', 'Lainnya'];
    List<Widget> tombolKategori = [];

    for (int i = 0; i < daftarKategori.length; i++) {
      if (i > 0) {
        tombolKategori.add(const SizedBox(width: 8));
      }
      tombolKategori.add(_buildKategoriItem(daftarKategori[i]));
    }

    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(children: tombolKategori),
      ),
    );
  }

  Widget _buildKategoriItem(String nama) {
    bool aktif = _kategoriDipilih == nama;

    return GestureDetector(
      onTap: () {
        setState(() {
          _kategoriDipilih = nama;
        });
      },
      child: Container(
        height: 34,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: aktif ? warnaPrimary : warnaSurface,
          borderRadius: BorderRadius.circular(999),
          boxShadow: [
            BoxShadow(
              color: aktif ? const Color(0x475A3FD6) : const Color(0x0D2E1D6B),
              blurRadius: aktif ? 14 : 8,
              offset: Offset(0, aktif ? 6 : 2),
            ),
          ],
        ),
        child: Text(
          nama,
          style: TextStyle(
            color: aktif ? Colors.white : warnaMuted,
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildProdukCard(Map<String, dynamic> produk) {
    return Container(
      padding: const EdgeInsets.all(8),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 74,
            width: double.infinity,
            decoration: BoxDecoration(
              color: produk['warna'] as Color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(produk['ikon'] as IconData, color: warnaIkon, size: 42),
          ),
          const SizedBox(height: 6),
          Text(
            produk['nama'] as String,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: warnaInk,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.1,
              height: 1.25,
            ),
          ),
          const Spacer(),
          Row(
            children: [
              Expanded(
                child: Text(
                  formatRupiah(produk['harga'] as int),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: warnaInk,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _tambahKeKeranjang(produk),
                child: Container(
                  width: 27,
                  height: 27,
                  decoration: BoxDecoration(
                    color: warnaAccent,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x52FF7A45),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 16),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRingkasanKeranjang(int jumlahItem, int totalHarga) {
    return Container(
      height: 58,
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: warnaSurface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F2E1D6B),
            blurRadius: 28,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: warnaAccentSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.shopping_bag_outlined,
              color: warnaAccent,
              size: 19,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$jumlahItem item',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: warnaMuted,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                Text(
                  formatRupiah(totalHarga),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: warnaInk,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: _bukaKeranjang,
            child: Container(
              height: 40,
              padding: const EdgeInsets.only(left: 14, right: 12),
              decoration: BoxDecoration(
                color: warnaPrimary,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x3D5A3FD6),
                    blurRadius: 14,
                    offset: Offset(0, 6),
                  ),
                ],
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Lihat Keranjang',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.chevron_right, color: Colors.white, size: 15),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        color: warnaSurface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x0F2E1D6B),
            blurRadius: 24,
            offset: Offset(0, -8),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _buildNavItem(
                Icons.home_outlined,
                'Home',
                false,
                () => _belumTersedia('Home'),
              ),
              _buildNavItem(Icons.point_of_sale_outlined, 'Kasir', true, () {}),
              _buildNavItem(
                Icons.history,
                'Riwayat',
                false,
                () => _belumTersedia('Riwayat'),
              ),
              _buildNavItem(Icons.person_outline, 'Profil', false, _bukaProfil),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    IconData ikon,
    String label,
    bool aktif,
    VoidCallback onTap,
  ) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 26,
              decoration: BoxDecoration(
                color: aktif ? warnaPrimarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Icon(
                ikon,
                color: aktif ? warnaPrimary : warnaMuted,
                size: 18,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                color: aktif ? warnaPrimary : warnaMuted,
                fontSize: 10.5,
                fontWeight: aktif ? FontWeight.w700 : FontWeight.w500,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
